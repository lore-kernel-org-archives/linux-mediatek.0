Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894A7606A686
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 16:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jkwEgwqh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozGpl6aZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Oe7Ui+kdUjBBzTFb81XMKhTbaWISw6sAT0V8znNzQas=; b=jkwEgwqhYeQtpt00QnyymFBegu
	U9XIAD6GJz6YO2xl4TNomN3n2OHC/5IViuAg3eZcZkYtTNw7cJbCBaKvGhu/3T390nR8oLPgvCunV
	Wf7yev8a6difh65Y1IXBZbUDzcPQ4T+/dfBhyJD6hvNPVXnDILLj5fPeN/osHiRmRp+R89wE8GRS+
	4tnoFcPn/sVCkxQIrhr1Xm79NuB65ZwIQ2wG138IPD2pD2Em9u+0/vobZ4uqpNHF2H4YI3txRcQVJ
	UHDJabv/H+FyH/jPARgr/ep+8CRTmIkrkQrzUs4jNUsBp4hk8BTQtckSLwCxLyWvF63o2gnkOOC9C
	z97D3dpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmmm-00000005Lor-3juR;
	Sun, 13 Dec 2026 16:50:56 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmme-00000005LXV-0EVP;
	Sun, 13 Dec 2026 16:50:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CA259437F0;
	Sun, 13 Dec 2026 16:50:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180647;
	b=fE4WHBPd2QAnbf1mJFuyABFrH1CGDG90ogtWWeWf+TGc51e+QAqCVNbWZnWeuYAut7WB
	 iogp2Fxi+M75+7MOJf+9Vp0u1KdADMYl4Om+lSQrgzo/OyoG9QTGYuD06eia9+1EHouzo
	 +3ogC1euJ7r+sE814zmNb6H4iZlMtZkAVxRoZ/6+37/thtWfAIA0OPNxMv2IKL+YlhfTy
	 UKFBav2V2SzdPDfNLgJKS5F9RjhGZwdeisxAHZKq151Io17TQeqzLAP+mVfdV+t7LJonC
	 DPy6aolISBEc3kcfy3UzAfrlAuOkstzvKK8hoL3Y/CJZEd7aH/yKBCK+EqF3zq33gnQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180647;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Oe7Ui+kdUjBBzTFb81XMKhTbaWISw6sAT0V8znNzQas=;
	b=pQSSLWdxuMHJPfPBzZaucviYlkI3hr9uS2YhqVyTXHtSnPLVQlc7pG3OYmW4ThYuL740
	 B8xwDO/y2YxUQ80CODb4my8g9wzjPpqpv5OQGp7/rg8y7rl+tTU0llIqGzs2X6I8OYCFe
	 6x1MF7d+01C6ng598qc5J3TQo7UsRRcvGlEeNj5zHnrWiAJ9XEgY9xwmDYbPtaWxcK0Wu
	 q/HGEbMQ2ignvGZMIoadlegVl9UroLaKFPO9rjH0vK7s1+ClIe1hGPzJWYutOqnqYm04T
	 pkfvuzgZ6rQnAr/99YwG8vO9fFui3e60NUIay12OLk8Uo3LrSZ1KBN04iTi5NXTGAqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B1981F01572;
	Sun, 13 Dec 2026 16:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180647;
	bh=Oe7Ui+kdUjBBzTFb81XMKhTbaWISw6sAT0V8znNzQas=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ozGpl6aZ9oIxlARFZyatFWLSzEUXvTIIGodqLWCCAs0q5KMPKJ0SQ6owWaMKRuuzu
	 PCXJ2Pjemz4jrqEWoHOY4DtvGko5e9Vn0KKtxvdG3mYE+arQk1uIbKsVSJpqOuiWWi
	 tRnzjj4a3N7ASNia2nVDyU7z7PaV/nGu0gLNGU2hpp7puxGxIpMhFNE1Db4y6H4eeF
	 57CTHTB/NWoeWUlI0KvPbBE9gBHQOvZHOI4CKJZjUQouFAyP+80/qRsZqWr7dqmFT7
	 b5hzzaimDVTfaKN/cM0oz1wQ+EPyNX1DTLjYpnizWEnQv2dA8pCSBDG3KMBpkCMFt7
	 OJ4+qL6sE5IbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B7657535B0;
	Sun, 13 Dec 2026 16:50:44 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:46 +0530
Subject: [PATCH v2 4/5] iio: adc: mt6359-auxadc: Fix the MT6373 buck
 temperature registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-auxadc-fixes-v2-4-ff69f02bb14d@yahoo.com>
References: <20261213-aries-auxadc-fixes-v2-0-ff69f02bb14d@yahoo.com>
In-Reply-To: <20261213-aries-auxadc-fixes-v2-0-ff69f02bb14d@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180642; l=1376;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=J6diNjgmlguXDNrpIR46chopxj7+Yos4CI+lICzMC/c=;
 b=eyELRvUhUpla/WVtZ6mj6M17OaRw3/g8XcauVv8I1j61Ny0EzcOJGNdOZPIuxp3WyfHXAN7O9
 ESSjOTdxnfuAvWa0Xkc5L2SoNeju2cMEQHAZcIjkeiTyi2Pe77TaVje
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
index d384615b6077..a0f02a1acf8e 100644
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



