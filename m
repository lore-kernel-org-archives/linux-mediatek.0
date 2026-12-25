Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA6D606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 25 Dec 2026 09:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GjyzD2dh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvfJNYWb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5hEVMHShqlCcvcXchUruILRsyJ/e9dCsAyypWHb7Nxw=; b=GjyzD2dhkoXvI0tL8HvHHtQsMU
	p5tRqQ6EDNchLviNGvxtGmBNA90OcAR7OLJetfzHaSaifWOZFlRrzj9b6oMERG63+bQgRSlcoizle
	CPSpyEj2toWdtujabUm3rd2R2mbakDJs5YOnTqqQYz8sUQaxchHgi0sV5PQVX09vZAKMs1hg1x99M
	vhMyBFPXt0ZxBUMl/t2GlxCo+FpVsaV8syjhu25g1mwimf9ixXNu6HGUYYeWi25IbpDotJweR8Fu9
	GoNYk+sc2xGDbAjFpNLPdsaizLsp12naoC39/vp3UIZDn2E9ybIJpiU+An4AtU50QP3Wk/JUe8T8n
	kjLdylyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh1cT-0000000GBwO-1K8s;
	Fri, 25 Dec 2026 09:29:49 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh1cQ-0000000GBvr-1yhF
	for linux-mediatek@lists.infradead.org;
	Fri, 25 Dec 2026 09:29:47 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38d03109f4cso624582eec.0
        for <linux-mediatek@lists.infradead.org>; Fri, 25 Dec 2026 01:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798190985; x=1798795785; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5hEVMHShqlCcvcXchUruILRsyJ/e9dCsAyypWHb7Nxw=;
        b=yvfJNYWbe5DUXI7PeYj+jweVKYOoKq8IPZQwAE1VJXfD8mYeKt1P3ZMLDiL2vc4Snb
         D2ZEnppxDYnVIiaxjwSIgGnlbYKgjWgqI1aihzaXG1NTi5QEuLyUMCE16YpXz2AduAtD
         7nboKRlcDGvAtaOtmQJOGZOy49/x6VH3kVsFcVqzPnhqiODFjvqU2ugJgo4Uqa/48BC0
         PZOk2ZWFdedZdkplFS4+nfTYTxiMKYQygsEHYYQqhHJfNfJqFwOUXVJBLEMMtVFduFPv
         UdFVfsdUYb5/SntUlhKbgIw3A3vtKxN2m8/YeLiToSt1qLhomodc6MFaCkj1crmmrKgd
         nkYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798190985; x=1798795785;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5hEVMHShqlCcvcXchUruILRsyJ/e9dCsAyypWHb7Nxw=;
        b=lLc+JNzLfx/NS8mUhORpnUjxLBZI8KR9DuAFOwkPEA6sPQ0W6apHBhqGOCbPi+wrL+
         ChEODuDU3Dcbya2zsQ65uiBlzHMBkTAGHzdrl09B8gTLOfwkW/vJtagtfVrHXJ7YFnMF
         ygLCwXIYyJPjJ7jTiMN+Bpq2uLyWV1IQuMQpnRgSF0/NNr6CLVjRxBkuK20uR5He6uUb
         3DPsviZtHK8r2F+u1t7gFQLluZNEbfmW86Azx8N0OX9j4Fr84acfEnRVYu8jZLcOM+C9
         cIkqW1DgPvb5J8oevttNvN369XUBi3uV1U2LkUU5EDtWq0Dd7xGt435MA1x4R3TXgdcS
         Jm1w==
X-Forwarded-Encrypted: i=1; AL+hErFedvI3Wn66yM1r70k2JnELUafHMiuvhB81vpsNs9vX1lUlClqDQxWg3RRLTGp7SZDxFno3/9Y0Rov1Av7Tzg==@lists.infradead.org
X-Gm-Message-State: AB4q+uH6HfVYMlEeditCq6OZ9G0YstZLbdkEV4NgzwDnvdcaTU0SzDRd
	VuWAaXeuLlDL+wc/RjZurQtyi2Zf13CmUdDNw08ng+0HZc4LpKcQSryY
X-Gm-Gg: AZFdTZfpPXzmCFpoqvaT7Tnpy5gRXN9YHOsvY5FyNodjlCu1xS+CVagLFfQM4a8iRTO
	nPGSXitFDjhsWgwWcGF/XkIYTu1cnD5ZW6n/X30Xp5cAdahvODgdB37II/VItt5+bwHNqQRx1aR
	FW913hR8fXs1zsJhyAgMRkpgTwyEJQ4EX23TF9j3DWg9jgHJjOFogZhcBPAtP5z7N3yu/gdxqLB
	XUKfGMC5SsdI5kCTHXUWJJJpYB7RH3INx0+v8sBbTjKHXP6O8XVthJr6ODOO/OGG2+bXo4S+1a8
	aGivRCQNiNH6r24w545srgSrAot++Si4yaIMmbn51SJT+H0yRmcnU8PTIiME9TkO7Z9GC8g3/OT
	RDM4Rcnp89YZWxEYMQt38hI4GNpjVIdLx6ztEMiLImmVleIe7i2n41vytDP+Rn1TDAxA6GnJZgI
	7afK/XvA7teunhESy3o4fAgOZJEOD9Q6ymhKKxQtmoEdY7znSH8t9DAurkZvpVrUauSYKID5RWS
	RwM5bDdTodz5KZsCVe5WMDv/3OewRNQXP5ywgQqXEHTfGJYZt9eJm4YVwpou/j/oEnlwb/L1whT
	eaw4WT5TebBBWXa4blBGH5Kz/GxylzHyixbZa/Psg2KgANrG2Ba91/w=
X-Received: by 2002:a05:7300:5b88:b0:38a:b324:3aac with SMTP id 5a478bee46e88-38b1830a543mr16130739eec.20.1798190985425;
        Fri, 25 Dec 2026 01:29:45 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm27444187eec.16.2026.12.25.01.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:29:45 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Allen Ye <allen.ye@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH mt76] wifi: mt76: mt7996: disable forced preamble puncturing when unpunctured
Date: Fri, 25 Dec 2026 01:29:40 -0800
Message-ID: <20261225092940.3729598-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_012946_509212_64BDD0DD 
X-CRM114-Status: UNSURE (   9.16  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7996_mcu_set_punct() unconditionally sends UNI_CMD_PP_EN_CTRL with
force_bitmap_ctrl = 2 and auto_mode = 0 on 5 GHz and 6 GHz channels even
when chandef->punctured is 0.

With force_bitmap_ctrl = 2, MT7996 WM firmware keeps the band in forced
static preamble-puncturing mode and routes multi-user DL OFDMA RU
allocation through the punctured RU path with a zero bitmap. On 6 GHz
EHT channels with concurrent multi-station downlink traffic, this
triggers band-wide downlink MCS collapse (MCS 1-2 for all stations,
persisting across client reassociation until a channel or width change).

Set force_bitmap_ctrl to 0 (matching PP_DISABLE in the vendor driver)
when chandef->punctured is 0, while keeping mode 2 when a non-zero
puncturing bitmap is active, so both unpunctured operation and
punctured-to-unpunctured transitions explicitly update firmware state.

Fixes: a46c4c164903 ("wifi: mt76: mt7996: pass the puncturing bitmap to the firmware")
Link: https://github.com/openwrt/mt76/issues/1204
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 79772fc..0465ba1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -4576,7 +4576,7 @@ int mt7996_mcu_set_punct(struct mt7996_phy *phy)
 		.len = cpu_to_le16(sizeof(req) - 4),
 		.mgmt_mode = 1,
 		.band_idx = phy->mt76->band_idx,
-		.force_bitmap_ctrl = 2,
+		.force_bitmap_ctrl = chandef->punctured ? 2 : 0,
 		.bitmap = cpu_to_le16(chandef->punctured),
 	};
 
-- 
2.43.0


