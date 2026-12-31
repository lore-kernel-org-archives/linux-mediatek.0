Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C79606A31F
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 21:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vKctID9/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z9BT9F8+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qTA3seUMORwF2+c8O0TKD4GLsgLAFgVlF8W5irGLazM=; b=vKctID9/Niseoa
	wtHYyZBXB9Fqoxsglq+a63vOLu9h/gPFvlAn78nPR0wnaJ+V46qmqTFJmgBRYNwvWDAHmWgQrogfO
	SlSFP9PsBmYi40uhFHZe3UpBl65qvX6KDo7ssXa0msK0iP2WKVbntUMqCh1aYExyJi8NrF2dW8e9O
	XusvD1+MrVHu+sfzrDOKZ6bNhGOShHYggNmkwVve/k0a6C2Vo8Ai/0w6GWHrkPp/+LP2H5raszMXf
	Mb/dXE8TvFh02EnmGXN2BS4BiEgq3+6QvmEL62++1wXe7s6/t+2B+2OT1/exEdRB2NtQRFwAgoUdo
	hbQ9nuROn2egnxzi8A3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjNzP-00000000ZYp-20QV;
	Thu, 31 Dec 2026 21:47:15 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjNzM-00000000ZXi-1tUF
	for linux-mediatek@lists.infradead.org;
	Thu, 31 Dec 2026 21:47:13 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bf4c07bef1so1156405e9.3
        for <linux-mediatek@lists.infradead.org>; Thu, 31 Dec 2026 13:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798753630; x=1799358430; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qTA3seUMORwF2+c8O0TKD4GLsgLAFgVlF8W5irGLazM=;
        b=z9BT9F8+Uuw3xZsT86a1eOVzEYQIDCzNpI3Q0dQHMMhI8lB3+LkmRX90xyQCqfIz3C
         HMTuqEQB1q0nSCCz5VAQ/TmIamDy/PXRp1aXLEbcaEiUjL0CC9TbBemqjKM4egWJwP1G
         +Ej5cIyNQjaX9VVPw0at15GklCa1xSrUmQ9/xCglCJnK6xnOdmGSr5+k1sxMF/lSsWpD
         fFAphr2UjgOPROtheWMLKAj/G+NGPh72a6DOl2pXfBZJV6ICmGx1V0v08ug8Li135MkY
         dpNBmTz8HJYg+gyi078vej236+osT3eBJB7e0DJ+1gRYfsS5P7uP/WaXKurZupxytFrL
         oLDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798753630; x=1799358430;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qTA3seUMORwF2+c8O0TKD4GLsgLAFgVlF8W5irGLazM=;
        b=A9AK4JHAagKZDEeJXTr/oq5X7Ajya9GDESNDUgwIYMFflxUZdqhYXYRvrlTXoFH2gm
         cYGJr7r+anDIKV2ZfpikkgdIxCAbehHjZ6nFYA0vQLLC6+t/yGkIMuOly9VvIb+nzATF
         zcxdn1cvPKX5jDfQFjMuX8zGy3HjWC0ygcsg+atoozSQ1FAJiPJAa8ezTzfYflMTP7jm
         Nvt1L5NwZX7kg+bEzZAMBrodBVr5Jny/cdXo1vhrY4p6gb56aOoTuba4pP0oOARGg6Xs
         QL5qHKX69+0arEGfsMOR1197K+QynNd82nv5eevybvZnOkuW9GaG9uhhRYTD68iU98nk
         8CIQ==
X-Forwarded-Encrypted: i=1; AL+hErF3A7GNJx33qvz21BpKtyxitS6D8HsbH3fSZohTs3IO7XCuaejSgXhn5gBaxFzrw6ZDEnPP4tJANGbfm7UVcQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uF5VDO8hdjpFJRTLaAgrKQNCVJ6DScMU27lEGvsHWZv8eCA8vam
	VFxGvisTJPx2VwwwoMlpiynvPlnRUbQt1FmnIPsSptw6g+I6IVB2oWZa
X-Gm-Gg: AZFdTZevX37D+yO4H3/C0NBtr2nnu4qjhwqbNg6ntUUD98fBSYw9ts56jpGXzMret/z
	KPVBbw8YjLFHsu9qAT1Uw4qXGnoyo+LXm+8BBLXKRhzrfr5ksOYeNrCLcLlEDfBTkho3OYAHQ8s
	BZwCkInSc7kg9ifXy9EOc8w+Ckf+Fuop8FHlkdNPYXt5KGfW6nEN/2FCI22sHG32PnCyWFfUMeq
	evABY7/AbhToAoZDrMCfNeZcqIH6lCQG9bcFvmWuzX3jrBX+4Se70hs5BF7dqqbeKKX3xiRI40C
	79MEVizp6GFZ9yhgweXlChE24s9PD7Yw2MW0eaQ+8Id+BsEpXcnUgdb2psBUemxgjOuhjTOwh+a
	3Xbs2dhgOfZ4mfzuXWOkl9A0MSnurDPllBbou3sNRSHbVpqHUvialxOiBD2VfnoHhsFM7yShDrB
	mWjJoQSBH9KFiv8LYM1AbL1LqwzybDwx0SFVfTBSRn50SCl/qMAtWaHqo/+PttUbaBl53ZLj/WY
	X0rtGVcTSdXXeo0dDpPTeGDWw1uf8lxNEEpx76FJSWqP9L+yw+yJ8o5+dD0X+0Xz6AdIvR7RYND
	l6IpJIAsUrMiF3qpEAJZWH25v4SduN/V+Yufe/cpw//przfbSCMG9cNkpleX4mK9R9DBjlIq2Ha
	E8Z35NKOBZUFsG5rdKhH6
X-Received: by 2002:a05:600d:8:b0:4bd:b2e4:9892 with SMTP id 5b1f17b1804b1-4bdcf85ea62mr386020615e9.2.1798753630216;
        Thu, 31 Dec 2026 13:47:10 -0800 (PST)
Received: from archlinux.tail29d403.ts.net ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm1143784795e9.3.2026.12.31.13.47.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:47:09 -0800 (PST)
From: =?UTF-8?q?Orkun=20Emin=20Sar=C4=B1?= <sariorkunemin@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: wifi: mt76: mt7925: reorder buffer can hold frames of a removed MLO link
Date: Fri,  1 Jan 2027 00:47:06 +0300
Message-ID: <20261231214706.2660641-3-sariorkunemin@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231214706.2660641-1-sariorkunemin@gmail.com>
References: <20261231214706.2660641-1-sariorkunemin@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_134712_499212_8B51D1FC 
X-CRM114-Status: UNSURE (   5.67  )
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

From reading the code (not reproduced): for MLO, status->wcid of an RX
frame is the per-link wcid (mt792x_mac.c:145-147), and the frame can be
parked in the default wcid's reorder buffer (agg-rx.c:186-188).
mt7925_mac_sta_remove_links() (main.c:1661-1672) frees the link wcid
with kfree_rcu() but doesn't drain the reorder buffer, and the BA
session survives the link change. When the parked frames are released
later (reorder timeout, next in-order frame or BAR),
mt76_check_ccmp_pn() and mt76_rx_convert() use the freed wcid
(mac80211.c:1432-1472).

An AP can arrange this by leaving a sequence number hole on a non-default
link and then removing that link (ML reconfiguration or TTLM). Whether
the free happens inside the reorder window depends on RCU timing, and
newer firmware answers BARs itself, so the practical impact may be low.
Devin's pending "wifi: mt76: mt7925: reorder RX frames for firmware
block ack sessions" (v2, 27.12) would start the driver reordering for
firmware sessions as well, so frames would end up in the reorder buffer
more often; adding Devin to Cc.

ba19a2575b fixed the same class for rx_amsdu.

Assisted-by: Claude:claude-opus-5-5

Thanks,
Orkun Emin Sarı

