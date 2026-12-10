Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13ACF606A68A
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 00:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cd0eS+yx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CnLvAkMT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Jthb4KgOgp5bIKcFmwkgHLx/6PchUlC0CAyjm8b+0D0=; b=Cd0eS+yx7lN7t8
	lpEFeXORQrIZ7vAM8T3cgD3CpyXPIFt+V7pSAAb7VgSTgjlbamQ8aNPjq/+uqAb6mDW73xAo9/Oq0
	mZPz4P4V+ryokDmYqWvj796ppD88NfQhCwYfud2HggoNcll1HIr4g1ADEQG8G7wq86rp5bNJKIw7d
	gc+wVI2khjo/Nws7VC8c9AU1suKdS1KCXohKiRcFlCkXEIrdMWuvWX/c6C7vVnfZ1CscQXWhZQkso
	3/CWu8od2ZNQtDXpUf0p/+0T/HAqPTxoUI9VHG2J2mav5uhzssbZdTNm9drNQfkFs5QCBtwZCPOQL
	IUsTINDxgHdDwSwi6FMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRqN-0000000DV4E-36gq;
	Thu, 10 Dec 2026 00:17:07 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq5-0000000DUjv-45cY
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 00:16:51 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-385c497bf94so3328278eec.1
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 16:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861809; x=1797466609; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jthb4KgOgp5bIKcFmwkgHLx/6PchUlC0CAyjm8b+0D0=;
        b=CnLvAkMTwimvHioSoVgmECTfL+bbZEDe9IaG0a8AmgrXzid6LDs4BJsqvk6RNAokkD
         pxWQzY5u9mPbtAxtD3Z2zSjrn1nUXljs+9Mazil6sOazngImAS0lAUryUhDE2Kc+1gtf
         EiixoxwKoO8/fnaE/N0lSTusovRUTHduR7Z34bq/nbZ17/EWv7EIBhdSjhs4auFHG34T
         OV99BDZomz5Nm5bZ5uh7Y9YEL9infj/xxDVsNOnwp1l0gtfjsdTFNm1XZidBJUzY6YhN
         6wbo4RWFcv85SHcFNofs8V7VeQrtWse8huf1FpLaw0PrOw1mDjy8b7AAdofqYzKpxsOf
         407w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861809; x=1797466609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jthb4KgOgp5bIKcFmwkgHLx/6PchUlC0CAyjm8b+0D0=;
        b=BvLBvxeqofoZ9Ry918Jp6ohjY+wUjeWcynvA59gFCB81qNutJbOzp8DPAK7fF1RMv+
         tsRZmShjdqMia2Tj7ruet1vecmyu3Rpte6RIbSIaVN1XI8NuGEnfALqZw5ZGdF0FLq1T
         hPzYJ/7eIKgq40n/YwFts34/4eHk4uYwJ+d7UkVuP+HgtBWvsTCjkox2PP+CYpR925Ad
         79cws7wNeZv2W91lcJl6/n4UsOXUTzTiaIgKBsDxisjGt1KVIDSGp9wRk+hD320Tbzfj
         F8n1CZEovayJBGVUcAF35ght4oCLwK2L1iSRcaYkLgYq7MXq8S30ANx6tvxVcNxKwt6Y
         9XOw==
X-Forwarded-Encrypted: i=1; AL+hErEAIOBpPHxfPjct1dnjAOXq1AwbJCuFpTIcvjnfZYku8u+hFXvzPcqaCFhFfDV0viJzM1S096DebYNU6Be2Sw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHByjmhOfRhY//0lyE/CuigPZjNWxdF90QWCCuO15UcXixpN1rc
	8AJgt6l6kt/NjjbLyQSUTLTa9ZC+LM0SwiIKswtLu9kajcrVyKqUUaP5
X-Gm-Gg: AZFdTZeYHNxgL2TJmUoj6R3QN1ZYENO6fckq1a1o2SylNa7y4ez9bk3hcDcUDhXlnUS
	hQfqiFFG7QPISOiA7o36QnC1jpw+es3WN/b8U7DVisBTJbhB34pTuvVShffIk9ukndNlYRZojYV
	Zv3PIPGbYK+YOSl6psATzxSU88Ot+gSmCwtGibnUGtnDrx1hQ7kpzhB8p0hXz9jjpo5WGy22B0h
	KTy2NTUWh+FaqpD0NX9lmjusDh+iSryFzBuF3mXm4Z647Pvw1cp9l3/tORiS4g/CeSE6GZoMiHB
	Z7QrqqgzVj2JE3zf9ATnM8vC97mBu4BMCDtIb+ePIx+JROzp5OrW0cKwJF8VNmb43DWwLb1OgAC
	yyKZ1KyqS+OkZOJlzsuFzQSEC8RvXRHVUDQrAxUlH8yyKz6sGBVmetjD43UiLEyjz0YdPWIsBBz
	kIka4XIQx89it15byYYGeQF8vxBbrV3uRwuAnLJg2i1SdF1KmAft77weRTTURHUgf8ScLz4xbd4
	g3NMUAHlue6WX6tzO1rget9cLIXLthIBcRjFwgB4d6gmpPRUij+JsTqJxjQgj5V7IQQThOkfujl
	V+Mj07PN5mG6C3wVOyS9mnUVgQMI6YieT07lFO6NUujobrvqAtU0+6ya7zKnFTqepuluMFmhZU4
	8CA1PjaErBqjrh1jcs4YO81Gb05YYa3sqKknh6NaSKu5mlNdW/rYhS3HmkIXi/HfGMRAJgnoK1v
	nxJM//HG0k2zFcmxgGeYhQx9s=
X-Received: by 2002:a05:7301:5403:b0:386:a1ae:6762 with SMTP id 5a478bee46e88-389bc566cd9mr3952236eec.36.1796861809358;
        Wed, 09 Dec 2026 16:16:49 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:48 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v1 7/9] wifi: mt76: mt76x2u: don't calibrate the channel being scanned
Date: Wed,  9 Dec 2026 16:16:17 -0800
Message-ID: <20261210001619.110708-8-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161650_042937_9F5C8B29 
X-CRM114-Status: GOOD (  10.54  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt76x2u_phy_set_channel() clears channel_cal_done and skips the channel
calibration while scanning. The calibration work runs every second
regardless, finds channel_cal_done clear and calibrates the scan
channel: it stops the MAC with mt76x2u_mac_stop() and runs the MCU
calibrations, about 1.15 s on an MT7612U, on a channel that the scan
leaves again shortly after. A single-channel off-channel scan took 2.8 s
instead of 1.5 s because of it.

Skip the calibration work while scanning. mt76x02_sw_scan_complete()
queues it again once the scan is done.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
index b63dd7f3ee80..b11a11f817d1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
@@ -47,9 +47,15 @@ void mt76x2u_phy_calibrate(struct work_struct *work)
 
 	mutex_lock(&dev->mt76.mutex);
 
-	mt76x2u_phy_channel_calibrate(dev, false);
-	mt76x2_phy_tssi_compensate(dev);
-	mt76x2_phy_update_channel_gain(dev);
+	/* Don't calibrate the channel being scanned: it is left again
+	 * shortly, and the calibration stops the MAC for over a second.
+	 * mt76x02_sw_scan_complete() queues this work again.
+	 */
+	if (!test_bit(MT76_SCANNING, &dev->mphy.state)) {
+		mt76x2u_phy_channel_calibrate(dev, false);
+		mt76x2_phy_tssi_compensate(dev);
+		mt76x2_phy_update_channel_gain(dev);
+	}
 
 	mutex_unlock(&dev->mt76.mutex);
 
-- 
2.56.1


