Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A245F606A31F
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 05:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3+NF6WDk;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=UZe5QH5Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=txkDoxTXxOf0QYKNYx/smYirtnBc3K5gGAEHFR47uo0=; b=3+NF6WDkAHyUoq89I3Sd4alRhq
	c3gC7BL3lmxoQltneOtAn37w0kWDJHPRnwDCugnpHPOMYK6c6R1ZgvM12Z8PR69sA/xy6K8D3SsC2
	XOHfVp4nEnDljSjI0beNFamFV83KYJtkWVeEBLt5KaAca0G1xmDCEBnUMlQEjp9W9WAKkGhR18OtC
	AaB+0o+ZDwACfBL6pvWQJYjYkFPGGcmkobI7ADikoGvPvqj3Kle6aNhOsX145yUurP3/InyTtufKA
	Z4QkW5yzOtuifxrkuQ+hTMffu/g6IUiCmDnxHLaTbzYOI6b40OXceAcScPgstc+1j2SKFaChPkjky
	Wd3SnpnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj8SZ-00000006toS-06Wl;
	Thu, 31 Dec 2026 05:12:19 +0000
Received: from out-197.mta1.migadu.com ([2001:41d0:203:375::c5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj8SV-00000006to8-3p1A
	for linux-mediatek@lists.infradead.org;
	Thu, 31 Dec 2026 05:12:18 +0000
X-Envelope-To: linux-mediatek@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=OoCG4zD/xY0H8VTy5esIordjl1NXnbtYoMPzrzAdsfc=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798693926; v=1; x=1799298726;
 b=UZe5QH5Z+yndmApXt4qfr9Lhxk4R4xA+QnMEIA6DDv0kZGHv12rpdOPA+YDQpRf7rCSzTbWf
 NxU5+rdAaegVioILR8XDSPPazY69zEIhS3Zi/+Bx6iisIioP5Ry2WL4qTunIvi/8M21z1kOABvl
 mXVMeS6cdwUJdm5fzOJO1/oQ7Wis85htWS2PYzajdqDgQE+fZLK9/yQ28xIvUQBcymKx3RXPJy7
 dj4g5qwBRNaopu0Yu4jSXrOPFChV/sf4a+RBlTs/eh3vofonvfoGefUFKGP8os+m7hNgb7SCAOG
 FqS/mHQIu6iwFpJq1zYkc+P9gvRr6OfG4oq9w8QZjvRbg==
X-Envelope-To: linux-mediatek@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id da49b8129a7a4233;
	Thu, 31 Dec 2026 05:12:05 +0000
X-Mizu-Trace-ID: da49b8129a7a4233
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Deren Wu <deren.wu@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	JB Tsai <jb.tsai@mediatek.com>,
	linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: [PATCH mt76] wifi: mt76: mt7925: report management frame protection only when in use
Date: Wed, 30 Dec 2026 22:11:58 -0700
Message-ID: <20261230221158.76251-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_211216_527857_1E902A15 
X-CRM114-Status: UNSURE (   9.89  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver tells the firmware that every station uses management frame
protection, even when it does not. Firmware 20261126 answers block ack
requests itself, so on a network without protection those answers go out
encrypted. My router ignores them, nothing is aggregated and the speed
collapses.

Tell the firmware what was negotiated.

On 7.4 with that router, an MT7925 card goes from about 60 Mbit/s up and
80 down to over 400 up and 800 down.

Fixes: 00e1ca0cad2e ("wifi: mt76: mt7925: set mt7925_mcu_sta_key_tlv according to link id")
Signed-off-by: Devin Wittmayer <lucid_duck@justthetip.ca>
---
Group keys have no station, so they keep the old value.

This applies with or without my pending block ack series. The mt76 tree
needs both: with this patch alone the download only reaches about 110 to
160 Mbit/s.

Tested with an MT7925 PCIe card in two machines and a Netgear A9000 at USB
2.0 and 3.0, with and without protection. An MT7927 shows no clear change.

 drivers/net/wireless/mediatek/mt76/mt7925/mcu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 7e64d05df5ea..993722bebf38 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -1896,7 +1896,7 @@ mt7925_mcu_sta_key_tlv(struct mt76_wcid *wcid,
 	sec = (struct sta_rec_sec_uni *)tlv;
 	sec->bss_idx = mconf->mt76.idx;
 	sec->is_authenticator = 0;
-	sec->mgmt_prot = 1; /* only used in MLO mode */
+	sec->mgmt_prot = sta ? sta->mfp : 1;
 	sec->wlan_idx = (u8)wcid->idx;
 
 	if (sta) {

base-commit: 238127baf88779c7d6c4656baca0882affd8276d
-- 
2.56.1


