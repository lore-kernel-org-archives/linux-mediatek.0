Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DD1606A31F
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 22:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2a++kGWs;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=mfeGGrCI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ItA3Db3IubViXWO5epuKGR8uCpQ4Y1Txc7Pawnaamq4=; b=2a++kGWsN5OEXc/X7OLlL2xihN
	xe89xAeJHbGjD9q7FwAWsxI0t4jcoxtB+PxImK7YL21/V/Vb62yh5ykgeydazDAORP6Bkjmf7P5gE
	s9ugKXF9vswdWLw1+H8TzLX8y7c1f2SuLQTGJsjm59a5zZevbMAINZHqundHCwvWeiiUbGT5GHT46
	YnO/OASein47CaycaAupbOMxNnKNxHFjjzdzZB2TUFvUMZNfv1aWqvdrSXelKpVg/Vig0xjNUSxYY
	sBLE3c07yAi9wMX3X7WLsq1JXkvbGPjyav3NnDI/FCHhmbpu5RHuQFwkZJgXNr6h/wNT90L+jCklL
	ZKODuLcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjl6Y-00000001x42-2ij0;
	Fri, 01 Jan 2027 22:28:10 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjl6W-00000001x2x-136p;
	Fri, 01 Jan 2027 22:28:09 +0000
Received: from abreu.speedport.ip (p57bd9057.dip0.t-ipconnect.de [87.189.144.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id E29F44C442F958;
	Fri, 01 Jan 2027 23:27:55 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Mark Brown <broonie@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] spi: mtk-nor: Lower level of error about missing interrupt to debug
Date: Fri,  1 Jan 2027 23:27:49 +0100
Message-ID: <20270101222750.160532-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798842476; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=ItA3Db3IubViXWO5epuKGR8uCpQ4Y1Txc7Pawnaamq4=; 
	b=mfeGGrCIi2xVf1OperI0MxU49fCnvOQCUbk7CBbHWYlycugnUouAanQ9pmns2qLqHPi+lfKAsE4X
	C2RivmrUg1sAM9G2lTF5Ph0Ok10Dl7qAR0yWSri3l+PJeQ9UK1gGW43Y2TIsCYZJuKvZpt+/ZpOqvm
	0PyOYUERTdwL5jyfNGmUxt0CoQ2mQUfGBEKI+mrvTVT/fEJ2P0up1kbalt7Y/OCv5tNsCpyCFR0g+X
	YyXJ1/pdS1FkPr1zBJexy6lSseqtW51rXLyWQZpynwy0eFLvIE/nKn7c+AkxU0yx0fbt6PKvFOIvmf
	Hi/uSmUUdMCEZLqNsUhxtNWitUJLN/yg==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_142808_448974_56091837 
X-CRM114-Status: GOOD (  13.78  )
X-Spam-Score: -4.4 (----)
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

On the Acer Chromebook R13 (mt8173-elm), the driver warns on each boot:

    mtk-spi-nor 1100d000.spi: IRQ not available.

The binding does not require the interrupt, and the device trees of MT2701,
MT7622, MT7623, MT7629 and MT8173 do not have one. The driver then polls
for the end of the DMA transfer, so nothing is wrong, and the user cannot
do anything about it. Errors other than a missing interrupt still fail the
probe.

Print the message only for debugging, say what the driver does instead, and
add the missing newline.

Tested on the Acer Chromebook R13: The warning is gone, and the flash can
be read:

    # dd if=/dev/mtd0ro bs=64k count=4 2>/dev/null | wc -c
    26214

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Code and commit message were written by an LLM (Claude Opus 5.6 in Claude
    Code), which also ran the tests. The tested kernel was commit 4282ca8931bb8
    with this patch, further fixes, and an out-of-tree GPU driver.

 drivers/spi/spi-mtk-nor.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-mtk-nor.c b/drivers/spi/spi-mtk-nor.c
index 0d5752ed085e2..423698aef6f0b 100644
--- a/drivers/spi/spi-mtk-nor.c
+++ b/drivers/spi/spi-mtk-nor.c
@@ -902,7 +902,7 @@ static int mtk_nor_probe(struct platform_device *pdev)
 			ret = irq;
 			goto err_disable_clk;
 		}
-		dev_warn(sp->dev, "IRQ not available.");
+		dev_dbg(sp->dev, "no interrupt, polling for DMA completion\n");
 	} else {
 		ret = devm_request_irq(sp->dev, irq, mtk_nor_irq_handler, 0,
 				       pdev->name, sp);

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.56.1


