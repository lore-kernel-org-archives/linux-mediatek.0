Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B422606A331
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 16:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d7J5HFqe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CpdkGdWe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3V5EZeBVpPTDvGcOOCcx+r8/7IO/cma4V+n10q15BL8=; b=d7J5HFqem4M/p20U6mKWV2r3QC
	Xi41hPF64ELNnoYylHILRs9OBlmjjjECM95U9RRTR/lxeuMBFL6ZAVUbxoE9ijNik+DrNfQpgRssb
	S0ehMmweSx7kbnSOI4J5Gc4wdcTOrFkooVoEwijp8mNFTF5ISeWPLuN1XxNIM1ve+yVLbDo+8krkW
	scvrhKjkUs/Zu34+tAqYXa9pvVblXDo47cnPCBpQEX4+qBjF3LtT+23SRspKdrgSfN+rEmo0/BX2z
	uslyR4AGPGLsM3509OW1p7njktbelWh54NU63wGJG61iJFZNpk4MfRHM6riMOPnpPQhl64BHR+dFo
	KfZ/7IRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmmk-00000005LjB-1g3D;
	Sun, 13 Dec 2026 16:50:54 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmmd-00000005LWU-2jGu;
	Sun, 13 Dec 2026 16:50:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DDF01605F1;
	Sun, 13 Dec 2026 16:50:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180646;
	b=nzsj5NwEErI1ZNY2mKO2/5d1GgOziLXl2zeyH3NBk8/xnUXsHe7A43PfhvUmTmlGrZCJ
	 nBYsRJ/34ZdWWVeifjx5j9a+i3kBFUUNySJjgG5oM16uECAH5U3O1wOzi5XtpL7+qc5Ua
	 OI6xLG4JR4CYcf2ssjo9OVE8/Rx1ksO6JtChftoFdy5IkRFOczB2UHEHZO9/JJ0ThqqCz
	 dlWy0rxhpRGHtdWeyMZQ5eBZhWCJ8sboQLXiTW6HplrneSzb4AP1SIAfCmYo+0ORT7Sqx
	 hgbjFA8xgCOnK6kljBW0QeXBtE/FqepwaI3rvOqAUlncFIIo1Vl2LcSOlRvZlFjONSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180646;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3V5EZeBVpPTDvGcOOCcx+r8/7IO/cma4V+n10q15BL8=;
	b=1HOx2EFu8reXqOH0Bpe+n1L5SiacpexpfEMnWZVCHuDF7sY+yQGWyD4KiVAtlMIdtZLn
	 AVxRV+48HrwjVSPNSruq0W3zxfy3GNQxjZAugEmpHD7hKlwFu7yVc9ARzLyVFZKWdx9re
	 TZhm09WfPtLpzr9UvY3+UhWTBXekzja14FNFrFNqnwDtLcCPS3xdRyyN/jS+Ushn8zPts
	 Ikb5iMTW7iZ3Y//YaA1rhqLRYweoXi6jGJ5aRDG8z6GifNn4JZwTr3WAlVG/32A0t4Yun
	 7NZ02x2lF6b9D1cdLQV0HUBrmF6lkIiuUH2rYMHW9+9H/bX8JRcdCwri80Rm6OdaA/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6C8631F0157F;
	Sun, 13 Dec 2026 16:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180646;
	bh=3V5EZeBVpPTDvGcOOCcx+r8/7IO/cma4V+n10q15BL8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CpdkGdWeoXCNHTOgX0L+L/Mj8aZ264IR4Kvr3sAuX3sTMi5okOzvLC17tvqj+RORT
	 LKahcPCwsRVT/PDfULzf8MbFKnHLpUpMPauMWQ83TrqheF6NpG106MksenS/+GzthP
	 LNzx07RnHTewYzewgaEsKRookjK8oZhPPuxAPArhJRITtBxdPFU1SMENn/b30nybQd
	 d/Ben77HzJ29f1IT9d/5aXwnjE6FzFAtpPmqjZgZNecA9jrolLgZluejJRFdpAVmdK
	 mn3cIjKAWBXIw1aV4ikfz7AY7a6pu1nSw4XBBurzqU6FTAMDK/lRnQj6KtsRr6tmYJ
	 Gg5o1OszaCeaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EB4D1535B4;
	Sun, 13 Dec 2026 16:50:44 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:47 +0530
Subject: [PATCH v2 5/5] iio: adc: mt6359-auxadc: Disconnect the VIN pull-up
 on errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-auxadc-fixes-v2-5-ff69f02bb14d@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180642; l=1917;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=dYCxW2dUYzXurb9Iwuq4NNGpfcnHnTTqpPwsciBlej4=;
 b=li/yDxpBgQ6FLGsaaj/DO/RD2LqNL9CgkgzSlFEniUMn9zU92i/xrnznu4alD0reZOwVgAgjY
 Fg7EuVz/bIBDDV7HUM8TWxVBhWiP8lquSEWyzpznWrLTPFcWIe5WYvl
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

When a VIN conversion fails, the pull-up stays connected to the input,
loading what is connected to it. Disconnect it in all cases.

Fixes: d6f49313272b ("iio: adc: mt6359: Add support for MediaTek MT6363 PMIC AUXADC")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/iio/adc/mt6359-auxadc.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/iio/adc/mt6359-auxadc.c b/drivers/iio/adc/mt6359-auxadc.c
index a0f02a1acf8e..2a86b91121bd 100644
--- a/drivers/iio/adc/mt6359-auxadc.c
+++ b/drivers/iio/adc/mt6359-auxadc.c
@@ -702,7 +702,7 @@ static int mt6359_auxadc_read_adc(struct mt6359_auxadc *adc_dev,
 	const struct mtk_pmic_auxadc_info *cinfo = adc_dev->chip_info;
 	const struct mtk_pmic_auxadc_chan *desc = &cinfo->desc[chan->scan_index];
 	struct regmap *regmap = adc_dev->regmap;
-	int ret, adc_stop_err;
+	int ret, adc_stop_err, pullup_err = 0;
 	u8 ext_sel;
 	u32 val;
 
@@ -736,20 +736,19 @@ static int mt6359_auxadc_read_adc(struct mt6359_auxadc *adc_dev,
 		adc_dev->timed_out = true;
 	}
 
-	/* If any sampling error occurred, the retrieved value is invalid */
-	if (ret)
-		return ret;
-
-	/* ...and deactivate the ADC GPIO if previously done */
+	/* Disconnect the pull-up even if the ADC did not complete. */
 	if (desc->ext_sel_idx >= 0) {
 		ext_sel = FIELD_PREP(MT6363_EXT_PURES_MASK, MT6363_PULLUP_RES_OPEN);
 
-		ret = regmap_update_bits(regmap, cinfo->regs[desc->ext_sel_idx],
-					 MT6363_EXT_PURES_MASK, ext_sel);
-		if (ret)
-			return ret;
+		pullup_err = regmap_update_bits(regmap, cinfo->regs[desc->ext_sel_idx],
+						MT6363_EXT_PURES_MASK, ext_sel);
 	}
 
+	if (ret)
+		return ret;
+	if (pullup_err)
+		return pullup_err;
+
 	/* Everything went fine, give back the ADC reading */
 	*out = val & GENMASK(chan->scan_type.realbits - 1, 0);
 	return 0;

-- 
2.56.1



