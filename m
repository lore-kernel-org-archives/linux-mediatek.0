Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08C2606A31C
	for <linux-mediatek@archiver.kernel.org>; Sat, 28 Nov 2026 19:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=39HHFzyL;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=sygYHDqS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=t2jR6JHgK1WZ0y/FBfxCHPJnW3Yf0ivZTRRaWEhbcVY=; b=39HHFzyLPlfaee
	X73Mx+sXSwFljvy/U96Gr3nNI4nM/sPhYWTe4UlrLT1czcsfC/i13nnGVm9Y5mj21JgIXmmC2EsgV
	7IdZQv2GjpPL9Dxx+nD64Jp0G0ruAiaNYym2XMvxXdS41FOC0S1nozRdOsIWbgxdeg+sP/YQcmWvx
	wSvvzZt9ldfU697qqoN9E6Gj3p+gtohiqCjXFJLdwR9H7GBk9seWukS7z7GPRnApWMwK/V0B63eN2
	Q/MMivDHFOlNf6aidiLAJDW/5HXAOHrGgxJ3ccrZJ4SSwnmHVENvpwwlIQH7esUN0f/1wLJcWft2s
	6iayCM4y7ixEHrQq1Bdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXOJJ-000000019FQ-3PwP;
	Sat, 28 Nov 2026 19:42:13 +0000
Received: from out-212.mta0.migadu.com ([2001:41d0:1004:224b::d4] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXOJG-000000019Eo-42kf
	for linux-mediatek@lists.infradead.org;
	Sat, 28 Nov 2026 19:42:13 +0000
X-Envelope-To: linux-mediatek@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=+rK+Y0F429HEkcbGS6PvR5tqK+tF3MtdZxwAEVsgIjw=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795894928; v=1; x=1796499728;
 b=sygYHDqS93UOimLAWadmu+Vp/qqaQedyfmRe+LSav4NFL+Ptajb/W7xPFM2wU3Ej4yFLbbZG
 sJ/CrWrR3zS3qBaPPkV1NgkGdWTCquFUZMtMlui7KZwAYuIE+e0twl7+zrKFjWMwL9bv3Ey1s3t
 hLy1oJj/3uWXUOO+R9joySXgKZpYQ1JpSUN/TuK30zYvZM96LA5gmGE2wQtS7nKiz0jeXO+KzOI
 G7DHMNF3QgLGUvXwvxQQl1+aHsM9DdecR5Nt7o1xc2AyaW+GVYekXcOTzXyMafsnQ/qG+ntyjEC
 aXR0NiQR7En7zhq/STXb8VtuCT2vddUS+mXVMLgJP24qw==
X-Envelope-To: linux-mediatek@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id c5c5445795f35a85;
	Sat, 28 Nov 2026 19:42:07 +0000
X-Mizu-Trace-ID: c5c5445795f35a85
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Aaron Beckendorf <albecken@mtu.edu>,
	martin@rfdeck.de,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-next 0/4] wifi: mt76: connac: honour more of radiotap for injected frames
Date: Sat, 28 Nov 2026 12:41:52 -0700
Message-ID: <20261128194156.112602-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261104142737.186484-1-albecken@mtu.edu>
References: <20261104142737.186484-1-albecken@mtu.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_114211_547975_9E2853D5 
X-CRM114-Status: UNSURE (   5.24  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Aaron's v2 makes connac2 honour an injected HT or VHT rate. These four
go on top of it.

Patch 1 honours a legacy rate, and patch 2 short GI, LDPC and STBC.
Patch 3 sends injected unicast data at its rate; today it never reaches
the air on 5 GHz and goes out at 1 Mbit/s on 2.4 GHz. Patch 4 sends an
injected no-ack unicast frame once, without the RTS that an MT7922 on a
protected channel sends to an empty address.

  tested on         MT7921AU over USB at both speeds, MT7922 over PCIe,
                    on Felix's tree; not the MT7915 family, which shares
                    this code, and not SDIO. Only injected frames change.
  injected cells    78 of 79 per chip as asked, in each pass; VHT MCS 9
                    at 20 MHz, which 802.11ac doesn't define for one
                    stream, goes out as MCS 8
  floods            every broadcast frame heard had short GI, LDPC and
                    STBC; over 99.7% of unicast heard, none before
  managed traffic   no change beyond run-to-run variation
  active monitor    same results with my active monitor v2 [1] applied

Not fixed here: on a protected channel, an MT7922 still sends that RTS
before an injected unicast frame that wants an ack. Stock does the same
for injected management frames.

Aaron's v2: https://lore.kernel.org/linux-wireless/20261104142737.186484-1-albecken@mtu.edu/
[1] https://lore.kernel.org/linux-wireless/20261123152154.99634-1-lucid_duck@justthetip.ca/



Devin Wittmayer (4):
  wifi: mt76: connac: honour an injected legacy rate
  wifi: mt76: connac: honour injected short GI, LDPC and STBC
  wifi: mt76: connac: send an injected unicast frame at its injected
    rate
  wifi: mt76: connac: send an injected no-ack frame unprotected

 .../wireless/mediatek/mt76/mt76_connac_mac.c  | 52 ++++++++++++++++++-
 1 file changed, 51 insertions(+), 1 deletion(-)


base-commit: 87868333220b542ff6237c93abdca84c71337f59
prerequisite-patch-id: a160a9f3f609e6118b1e2336b0faf074d186b036
-- 
2.56.1


