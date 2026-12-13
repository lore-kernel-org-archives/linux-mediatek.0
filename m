Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F4E606A680
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k0rESzEv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxFJzr+C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SvbERpHKRZAg9Cv4v0roby9RqBjnwRRPoEJ+EMisvKo=; b=k0rESzEvxMSopfNxHlBvXtrH0x
	sOA1jNzzjOjHFV9pi+2SPhwfHe5+D3SEH87o+cjYRQmvYWKSWmMyX6g4soZn4DKQYFclXiO1VFc6z
	elVs0bUNb1SLpDa8bbfSoWnUcUrd0e1jgNTeVR1fyZ1nCKFsoTmf79LUw5XLjEg3/dj2QYNvDT842
	sMgcPue6VNIwvAWI5kq01ZfQcsGMrlhXqjYdYw894byPJqaki01RVqSxAPCPd5C/YTBGojVNnDLvz
	N3tPICjLB28NxsNnCown6gAHHnokSuhHLEwvnKdBoWzlQuyYtqwACJOISL36CshlZEw5EQxb6nYij
	Q8velqQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf14-000000049Hw-2s0C;
	Sun, 13 Dec 2026 08:33:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf0v-00000004998-17uj;
	Sun, 13 Dec 2026 08:33:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CDB7D44D83;
	Sun, 13 Dec 2026 08:33:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150780;
	b=suOO6/LvMuZUc5SlAmzRD9WvFsPl+LEdRU9qS5yDiB5JRqo9fCTj5T/jtB1yq8JX7W+C
	 hkKZYUZeQTOSI/OEhxUoxqXB6Splm7L8uxfYw9/1v5gR7y7Nzd2M/XEXkNa8putFtUU5r
	 22COIoQZpVCLsrC+zLZEvUx+LMQBZi5xw4Ib3n7v3K85fEnTCZCsRT/TtiF8sZCdwXo52
	 YkfVQTmtmdVTOGqskPsWTYEs8/v7z0KLo9yH0yqAKQ3aCBHivngC+L60ZGVOhoIKRDy38
	 NwaLlFIyCdtpMtg9XPrZE1ZLECw2HBNWg9TqeUyxqBdnF6k1ylp3CE5P+gYPxbraQ0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150780;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SvbERpHKRZAg9Cv4v0roby9RqBjnwRRPoEJ+EMisvKo=;
	b=UuUlS96AQckxpJHrKN1jK0jvtK+YFKzYM1jl8E3GXtw3mBdwRYomdRxJ87l6QebQAtBH
	 BgezKcUwklhcgWL8XP/rb7bM85sE37w+k0/IpATbB24SUnMAICNwqioQ5OfgpV6DF4Btk
	 0wRxalzyNeqGJ2bHRhRSv7qwISOdHkR+pInACJ1AaZcnLT/cm9DtPS4whKLIcazt54tKq
	 BgKhowbjvubITBeu7/5KNxOTKwC/eVkJ6xuNRzkpYQdffw/kHpJ7fx2H8OvHNgQxAOy3L
	 8vCljjIdCR/znTn9RZUk9EcUwXDJhk9ioU+HkAWQbz1bHn1sK2XaN6fyzsgw62w4fiA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 01ADD1F0156C;
	Sun, 13 Dec 2026 08:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150780;
	bh=SvbERpHKRZAg9Cv4v0roby9RqBjnwRRPoEJ+EMisvKo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TxFJzr+CJoHBmNLa8BIlBHCDMIlREAby4ttZxfERBaXR6xWh6JcMf3ggl+3bJpaqU
	 18vq7VqKZExhG6KC6/1YjfQOjrKT7wxauvlh4LWSTj/KardnvLOHMYPn8hAO3wiLag
	 PZVsSg38bJms0YK0YgkPqso1N3dGXACqyL37eJ05kRJ+Sb8V7Ii9u7/uUSrCCxHG4Z
	 MQ56t1wYl6IGR7e77zDl9pjqSwdtyx2YXme0k4/0J/cg4dRS+ZpeXjpQYHltiWHUdt
	 JG5pAfBCkmhqRmEIXcu5k//GnW5MEuBZZFsqcWKv1nLs685L1x4ND9dRfPzg8REE93
	 NVsczBMqEFLIg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7F8325327D;
	Sun, 13 Dec 2026 08:32:58 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:02:57 +0530
Subject: [PATCH 1/4] iio: adc: mt6359-auxadc: Fix the MT6363 VIN input
 select register
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-auxadc-fixes-v1-1-36cddec191d3@yahoo.com>
References: <20261213-aries-auxadc-fixes-v1-0-36cddec191d3@yahoo.com>
In-Reply-To: <20261213-aries-auxadc-fixes-v1-0-36cddec191d3@yahoo.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>, 
 Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150777; l=960;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=OE5qfX0N6KYTLwZdUsD2D1+I3GSefbrgCvpOu96cIZ8=;
 b=PB2qdelGnE6NlL796dffAzf6fik9Le2SMYjCvwhYOxlE2t41y6jMWxjYsElxC3aoBxGebLtAv
 40B/Rl/GGHXA9d9pw1bXbwWkXZCUZD6ZDfFqdmgyVDmeYg3uLDLVtH3
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The VIN channels select their input in PMIC_AUXADC_SDMADC_CON0, which is
missing from the register table of the MT6363 and MT6373. Reading a VIN
channel then writes the input select and pull-up to register 0 of the
PMIC.

Add the register.

Fixes: d6f49313272b ("iio: adc: mt6359: Add support for MediaTek MT6363 PMIC AUXADC")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/iio/adc/mt6359-auxadc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/adc/mt6359-auxadc.c b/drivers/iio/adc/mt6359-auxadc.c
index 433af32a9381..8fc7ba4d76b6 100644
--- a/drivers/iio/adc/mt6359-auxadc.c
+++ b/drivers/iio/adc/mt6359-auxadc.c
@@ -408,6 +408,7 @@ static const u16 mt6363_auxadc_regs[] = {
 	[PMIC_AUXADC_RQST1]	= 0x1109,
 	[PMIC_AUXADC_RQST3]	= 0x110c,
 	[PMIC_AUXADC_ADC0]	= 0x1088,
+	[PMIC_AUXADC_SDMADC_CON0] = 0x11c4,
 	[PMIC_AUXADC_IMP0]	= 0x1208,
 	[PMIC_AUXADC_IMP1]	= 0x1209,
 };

-- 
2.56.1



