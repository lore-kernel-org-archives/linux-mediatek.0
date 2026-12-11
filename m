Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E91606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sjsd+VG9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oH6HjRbR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gcRhN2glJ4bw1x6K9g3++Hq1Kpp8yQodevbof4ycycU=; b=Sjsd+VG9XA8v7a8HL77/Wojy3l
	QC/rIPyDIY0wRylsnlESOQKd5xftruvfBMijQqbLkLkcWb5b3lxJYpc9ruVLD3zHi7h6hWc92dUO4
	a7yhYssyd5MuBmOXPMKX7kfuNMgcdiWdy7N9tv4VFFfvaBFci1gm5ay8Ldh3U6vY+F9wBwohcE4xu
	FwRItQ8vQ/aZJtyZls9ZDJAWZWDT1Y41AlzrN4giS+Mk6l3K5/KCAqKIRpzY9gxscuwasdmJCwthY
	YYfPLM8uuOW76KL/5n2NXBnlD4GZHnISuI1DJ10HYDRyriEx103x0Upn/ng+pMNZJNqdJcA8qmyNu
	P87v0+KQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbplY-0000000H2kr-3Suc;
	Fri, 11 Dec 2026 01:49:44 +0000
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbplX-0000000H2je-0kqA
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:49:44 +0000
Received: by mail-dl1-x1232.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1011330c88.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:49:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953782; x=1797558582; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gcRhN2glJ4bw1x6K9g3++Hq1Kpp8yQodevbof4ycycU=;
        b=oH6HjRbRWE1RMorWF3K7aOPyNZkVI4xyU96NV1lqRaDlFYvrTklDcemh6zdSaora+M
         j+3SooI6f8LVKpM9MCyzxW56Pq3bMHNVW78Xd338hlqNQYGgPyH0C+vu4BSRFp5OjMx2
         d4Kf5F4TBIa69AxOShFkSYS3jdYL5oHcuYmISGLhPkICcFoyL4+RwIKJOBe8/kOI7HXo
         kdYl3nTlsW/avKoJTQ9skbm01KLSizIpOq+Wa1r4+oekxwhoLCeNcLA3SaZXcWorHu09
         v/JsSTX20N9V0a0BWnHcCGAfkAaSFDID0UBaNhjRnM7ZgsA4fcIHuw0OMuGcWxDcHvsf
         rvcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953782; x=1797558582;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gcRhN2glJ4bw1x6K9g3++Hq1Kpp8yQodevbof4ycycU=;
        b=lTdYpkCtkNHWu3ovP62I2I5kXIEpth8mM6BxAyxs0YHLqFU/UFUWReFDYcDmeAWybc
         hJ4nKRxFEa7EhFlNJD7KPdp0YCkYq8D6YlgJTiet4xoNs1vXe3MoD7JYGsXRewCT11SX
         bnM8ePZBTgq4Ng3wchF4OXNDHQzTOIjOi/kXKBigoF6gEOEfk23VSL92PNJ1dmO6TDSS
         j5JMRTqYxvqa41MF51SZulfqi8N3MwVFu+Rw+18g77wXD6h7dgVcogqxO4uanbU1ZXtr
         yIIq//6O7r41GuHGupgvrAOUTueZyu6Gw46UF6+MbfUbWdkv+NrN5GLBCCH+xbgxH8wH
         a84Q==
X-Forwarded-Encrypted: i=1; AL+hErFan8+B82EgobR57Iz7LW0jIyljhCJRBZQ+X2wuaQBtfg0F8+XvGoCCvqwiCRpte4XKeqwhZN60Sthvb3DeHA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9dgSbl6O7DeI7ucbNBciFL/H+Ru5fgVrrq4mvBjq5G/4vRAwCG
	iFhIBs5axEigepvHYDgUKiSyr5Yk2ANbiaApnbzOuE7KVBLCW24in2KMdPfGKFoJ
X-Gm-Gg: AZFdTZc7u4dPXUD0HJmiQHI5BCZqrLK9QvlpJujtofW+wrkFvyN3/OOWRu38N7CAFiF
	cP3xmhGeb8KIx6fqVX6cMU/zDfk2mkwIHixlj2cCHZFjayLZTXKd2DknrrnX7X/cqZv560wIjc2
	p2B/bDn5Zt/Nt/S0mQF3IcZpiiF0xx353J7cOEMU6ouYCoTSdSIJAwBg+uB++6UwF5vVXVvG41q
	L/mShyT5+03hjt27DJ1ObpP66wscqognWhRXWAH1FDAx2z1d2sa4PZ6t7obQVFVxgDqWfyuFstN
	rDwapkac9xMCzIqL07dMlVwxKP86ldmquKbAcc7il7kzM3fICmh/Vysxkh58ChlYkJzwALXpUz8
	i2v8TtLnOMPkBCxj3x8Y9SL/UAcDEuLXCIvraUS6skUrcRZ2tSHnG4LuXvmGZExh1OZC4gbuBMi
	6YRa1+gdIJeXhEb1JV9HJ6KDhf3hZ9kjBqX7/mRG227uLiFjvly+i7My7EcCB3Aztuy0IlLKWdD
	PrJ1XOoIcOKhp+81mR+p1o50Nd283lY/b4bVggxTzwhjYOdDVrzoDhR+FEANQ072rNusH7k6T1D
	jen5Om/GN4Gloex/cNGMdafVF2wi5G6uUj34
X-Received: by 2002:a05:7022:b048:20b0:1b4:caae:3324 with SMTP id a92af1059eb24-1b614dd0b97mr1133118c88.21.1796953782466;
        Thu, 10 Dec 2026 17:49:42 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef6fcsm428363c88.5.2026.12.10.17.49.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:42 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless 0/2] wifi: mt76: mt7996: harden TXFREE epilogue and MSDU bounds
Date: Thu, 10 Dec 2026 17:49:35 -0800
Message-ID: <20261211014937.2958293-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_174943_219059_0FA45F31 
X-CRM114-Status: UNSURE (   4.76  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This 2-patch series fixes two TXFREE completion bugs in mt7996:

1. Finish partial TX free batches at the end of mt7996_mac_tx_free(),
   validate fixed-header and 4-byte word bounds (including v7 lookahead),
   and fall back to allocation-free skb_header_pointer() reads on
   fragmented TXFREE skbs if pskb_may_pull() fails so trailing
   completions are never leaked or read out of bounds.
2. Bound inner TXFREE token processing by the MSDU count advertised
   in the TXFREE header.

Yanghan Ye (2):
  wifi: mt76: mt7996: finish partial TX free batches
  wifi: mt76: mt7996: bound TXFREE MSDU processing by header count

 drivers/net/wireless/mediatek/mt76/mt7996/mac.c | 77 +++++++++++++++++++++++++++++++++++++++++++++---------------
 1 file changed, 58 insertions(+), 19 deletions(-)

-- 
2.43.0


