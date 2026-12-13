Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3735606A33E
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ut4N9jI5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQLUNQnI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=82cd/dIRnQsUaFSvyeGn+az7XHpyuoqAB6vG3wUfbEs=; b=ut4N9jI5C3Cc45gYd7mT5RAm6D
	MrnXOMXHvXjRCRTeVnHH0joPQUzdGU6CaifnXe9lV78BLF6icmKEV4wJ5sb6Dc+S1SzHgigk3hIBg
	5NKXRtTeHHj2cK5gsjcxvuLxbXU7o4f1uHTTRXLdE3VanlWAcXbG4TgVn3KwfIlEr69fncxRTD7Dw
	6nU/3mEOJWbZiKTVbRO3ETWadEkb6iVFq12rZVwe2wSPETHr+YakoeMftXr1k80KWbC3kI716kMdD
	/xLZnlboemJQFH3L11qany2FRqNru6Z5LGFcR1DHQUzWB78v/79hHo065+BT229gvIGD28qU+hKzg
	o1yEdEzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf14-000000049HW-2LpJ;
	Sun, 13 Dec 2026 08:33:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf0v-0000000499D-1E6m;
	Sun, 13 Dec 2026 08:33:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 07A8A44DEB;
	Sun, 13 Dec 2026 08:33:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150780;
	b=SgYk4G744uu9KqeCSO/reknm1zlfWJSrvR889a7TRzLjsSx4rIL4PX+VsxY8h2Q+qAJw
	 5mhz9n7gsJrHphRM/yCpxYiTxz/oFh8C5FdUGaQbz1dML7V4FeJRe8xtCyvhoC49We5F5
	 rTCFcBlOWJ1oplQNTao93pCcM0ksTJX8x/tGWmaQwUT8wzo82vxm8eWG1j/orHtkIJMOk
	 w/rrM3GIVK59Lqy43fjND3At1VVH3yKmYOBujYVSaEipIG/+bkvp9zCfL9WiNPQdAyUCc
	 HCUZYv+tfYMHN3jTQRt23MxdHJidyNDsua5EjNCbFbc2J2di7Y7JWFs9cpxBjZ1aPRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150780;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=82cd/dIRnQsUaFSvyeGn+az7XHpyuoqAB6vG3wUfbEs=;
	b=DEGMugpkbXprBl4mjtboQICV4KnHPATs4QKGMI9XCigtfRfhrpvSoA/Da5dGVG46cSBP
	 9wZUU1xyB6Aqh2rj3VgoIEeIIR7Q6eFExhgZjlRFndV9ZIADFDgOuaqWSbmkV4I6ISw05
	 ay1Uxhe3ekCFA2b6nm86Nx8Fpyy9Q1hLT94pdYIQCED0JiHFr0UEFGFoMLXMoVmMQUbJn
	 DeENfdqd7mbpqhh+buojQWHYkn5qbRUdQjZJHVZgU+GdlFrKQsIRXs7TZB8itcT5dLZw8
	 gDU2kzMYn9JrOgDaK0VqZU+x7i/rkhLHyOe21o5g/IgAckPotYTal+mRJh2cTtE0w0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 68E721F01567;
	Sun, 13 Dec 2026 08:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150780;
	bh=82cd/dIRnQsUaFSvyeGn+az7XHpyuoqAB6vG3wUfbEs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EQLUNQnIo8zad8CjkTYGDseKe+cSP5iRsJKyFIySwknMTqgGvo+fvHeoEf45NsN46
	 9y+SLI/UF99DUhEKhQ0x/KQrEYBONzYf94SjCJ/SNnmZDwbsgHIKzZUj9Q8VMBMm/D
	 fsvrzdMzgENze2+NdDjM0qsYNEpzWXrUap0iqTIGtgCofH9US2c/8cn7/JjziWgYwB
	 aHjOWWYWgXoLXMGst55e4plwPDPUmGnCUPUSMaQ51hEYaH44Jz8nZWyHELnXcv1eWM
	 dgRaUDPd+mk74/ZLK3NKtzioF5wnAlgkoFHj3y5ePpAeV1FLM/cWfcTMiNjUtx/BRf
	 J5aLfeHTKmqxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DDE9553285;
	Sun, 13 Dec 2026 08:32:58 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:02:59 +0530
Subject: [PATCH 3/4] iio: adc: mt6359-auxadc: Fix the MT6373 buck
 temperature registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-auxadc-fixes-v1-3-36cddec191d3@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150777; l=1376;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=ehImO+vRU5jgc5NRGPcJqYymLKcrG2VytCNuOGWFrgI=;
 b=F4rDF8UdAZdr8s8IS3Pp7S4VAmqS2njelkTia5or1C8TO5F/6XDjEhOYuWicjr9nDob81A37i
 A+NMtURWE/0CdJQXFpVv+GCk/gs9pAr0QxLYmNVZHZpanT8c3HLHRuW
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

The VCORE, VPROC and VGPU temperatures of the MT6373 are 30 to 32
registers past ADC0, not at the MT6363 offsets.

Fixes: 1a4deda6c68f ("iio: adc: mt6359: Add support for MediaTek MT6373 PMIC AUXADC")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/iio/adc/mt6359-auxadc.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/mt6359-auxadc.c b/drivers/iio/adc/mt6359-auxadc.c
index f9286038dc6f..ed78cde4d087 100644
--- a/drivers/iio/adc/mt6359-auxadc.c
+++ b/drivers/iio/adc/mt6359-auxadc.c
@@ -416,9 +416,9 @@ static const u16 mt6363_auxadc_regs[] = {
 
 static const struct iio_chan_spec mt6373_auxadc_channels[] = {
 	MTK_PMIC_IIO_CHAN(MT6363, chip_temp, CHIP_TEMP, 4, 12, IIO_TEMP),
-	MTK_PMIC_IIO_CHAN(MT6363, vcore_temp, VCORE_TEMP, 38, 12, IIO_TEMP),
-	MTK_PMIC_IIO_CHAN(MT6363, vproc_temp, VPROC_TEMP, 39, 12, IIO_TEMP),
-	MTK_PMIC_IIO_CHAN(MT6363, vgpu_temp, VGPU_TEMP, 40, 12, IIO_TEMP),
+	MTK_PMIC_IIO_CHAN(MT6363, vcore_temp, VCORE_TEMP, 30, 12, IIO_TEMP),
+	MTK_PMIC_IIO_CHAN(MT6363, vproc_temp, VPROC_TEMP, 31, 12, IIO_TEMP),
+	MTK_PMIC_IIO_CHAN(MT6363, vgpu_temp, VGPU_TEMP, 32, 12, IIO_TEMP),
 
 	/* For VIN, ADC12 holds the result depending on which GPIO was activated */
 	MTK_PMIC_IIO_CHAN(MT6363, in1_v, VIN1, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),

-- 
2.56.1



