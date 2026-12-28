Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6573E606A686
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 10:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D3Lj5iNG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JrtsKtVr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cT1LGKPbvtsjtRrChrS+jqz6h7rjPEsT5iRwH0NS+Qo=; b=D3Lj5iNGslkDha6DOSYLAxCAJl
	Rael5Yisjm09OwDaGA2Q5V2ff8TzBEB140YX+nsYE5wPGHEmeoC2pBN7DBTELgVYZ/DYbtu95pCJE
	xSKi1zNrKzDqNv8A/g7YtKBnYi1EP8bwWfZgpANryrHbM9TKMY5bMr1K/Kd7VedqQszro0Za8teBk
	ZKw7UUklohzYiKgWn+0xsf11WvzE4QjifUY5mZGuKfFPgcmQeybfsVG/n9wbPUV1N/Z5DAV2qt1Zd
	QazoEOosA7YZlJV38XQNYQTldyeuYEKtdgJu9tz9y3m6IjWJJvi1wrP0F17AcFUA5siyg2e9inUkF
	xRs4TTXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8MR-00000001xTM-0VCA;
	Mon, 28 Dec 2026 10:53:51 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8MO-00000001xRC-0vj9
	for linux-mediatek@lists.infradead.org;
	Mon, 28 Dec 2026 10:53:50 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38acbc73b74so5178135eec.0
        for <linux-mediatek@lists.infradead.org>; Mon, 28 Dec 2026 02:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798455227; x=1799060027; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cT1LGKPbvtsjtRrChrS+jqz6h7rjPEsT5iRwH0NS+Qo=;
        b=JrtsKtVrv8WwxpLtqCVszyNm1114E84Yzd3L3ugkJ1ib54W2IE01LwxMKJm4I6WA9v
         ZxyafnQRKJs0/XhIDwxGqw/SsF+QR4VuACuRbzdR0BnPN77ETutbiXdfrVgmfhALTbzP
         eTOG0jGV4GXUw9KRLKSLG6JpDw5J8D+RefYnk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455227; x=1799060027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cT1LGKPbvtsjtRrChrS+jqz6h7rjPEsT5iRwH0NS+Qo=;
        b=Gucq9xMFZTADXlPgtNAgZfr2A1FcShWCIKOIjoqHXoIxz7JnYuTq0N+MszQnuC24pi
         e6iFTBzvdRmFwRylD3WCIRDU0l+nQeK+2W8008sXU6rlXAYD3vzD51o/64wYkQBn83Mi
         nqd10Wml28sLm3azLS2TQi9oSpJlbKHFZzegVNxcLPf80hKXOFFFl1asyANrHiegktOM
         2jWt+UTc1rH8L5wNxVAgItpET0RdyKOymi2uNH/aOwS8kO5g6Kx36yoL35W3IneBOd7i
         D/ghKIf6F2wZbIn45t4uHZ3G2mapi9Vy5QX2n/UdhtDCBogLsDCHIzfJ4Yhsjnb85t5y
         Nfyw==
X-Forwarded-Encrypted: i=1; AL+hErHYwdLGbNQU6XJv9WJP3CnTrh7et/wEyNIeP4pOACtBxRiXlW/BnpVi/HaAuxMPuen4xaVIM0Pzm/Bwx39XPg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEpfh/bYEcciMqprE57fY27NFJvwh5zfdzb5PbWq7fP+run21Ok
	tNV/ZicpGTdImYnQRqHmYavcucZ4aLlPRj1Hh+Biapq2cHhqjlH9nVvdzwgV/yObJA==
X-Gm-Gg: AZFdTZcOJBuqVWkIA+HSHUYpqxdqeHfLWY6sf7cp0nNEkVD8wYTHBcn/GJ4cY+hMTWL
	1wXpry9CtyVjANRIuo9cPk0ar+Odgnj+SdlNx4ekO275NDj7NiJaSTf/2pQbTBwVAFgcdYRV+t2
	YGiz0kLEeoly12z0kIrguxvBCBZNFVQ4WA3BLGOmHPb8pJ/YFZ0kaFLHUJYk0aijItrkhNf4naI
	JgH/5xmsvzQKHX7RIm9lg1p0JuLi0klrp9Q42mYX+Gso9kEGcA3RsV26nAycrdJnD0ryg4LUZCS
	zJY6YbeIIX5JJJVzqHa9/M0p4x2xbLJ6+JwXN9S1M2oeCgzyOS+o4CEVQsrkM9H55yK1YtSBwFf
	KciDwIuEV2n2prYMw7GDFcMcoNiDsxx6OoLvLbTLZDMQjb6ColTXC/yfpVJCMM7f27vFkg1nKnW
	rKBJeap94ooy1nUap0X/tm7HFRzBSK8gcNRPmNFbfy5xMMRmHODs1F5obPhctOetcAcbfydFNgb
	GVYI7qXadJym5vrAc8y9xuF5c3bGy1wS5gpHaZVl/s8RGbSQ4LQT/7Flerfk/iVSu9hjDwyPnUU
	gnuhzJZSuEiYQSyQBECj9Q3Ge0x9Y9QPBFt020dAapQ7wfegzskhEIlXp9glrjVaaAHGI9L6TVe
	S1Zs0FLQRFMOsF0p6afa9zSUzRb5v6iW8Lc6GZ7Yl
X-Received: by 2002:a05:7301:1484:b0:38a:4653:4fd5 with SMTP id 5a478bee46e88-38b27ad3efamr33441214eec.14.1798455227299;
        Mon, 28 Dec 2026 02:53:47 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (244.140.236.35.bc.googleusercontent.com. [35.236.140.244])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm21674342eec.17.2026.12.28.02.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:53:46 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Mon, 28 Dec 2026 18:53:18 +0800
Subject: [PATCH 1/2] PCI: mediatek-gen3: Use raw_spin_lock_irqsave() in IRQ
 save/restore
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-1-d3adc44b5934@chromium.org>
References: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
In-Reply-To: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
To: Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_025348_283162_5E457D8E 
X-CRM114-Status: UNSURE (   8.56  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.4 (---)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, Jianjun Wang <jianjun.wang@mediatek.com>, linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pcie->irq_lock is acquired in interrupt context by the MSI and INTx
irq_chip callbacks, so mtk_pcie_irq_save() and mtk_pcie_irq_restore()
can't use plain raw_spin_lock() with local IRQs enabled.

Use raw_spin_lock_irqsave() and raw_spin_unlock_irqrestore() instead.

Fixes: d537dc125f07 ("PCI: mediatek-gen3: Add system PM support")
Signed-off-by: Fei Shao <fshao@chromium.org>
---
 drivers/pci/controller/pcie-mediatek-gen3.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/controller/pcie-mediatek-gen3.c
index 970efdcf1cb1..6c1e124e72a4 100644
--- a/drivers/pci/controller/pcie-mediatek-gen3.c
+++ b/drivers/pci/controller/pcie-mediatek-gen3.c
@@ -1303,9 +1303,10 @@ static void mtk_pcie_shutdown(struct platform_device *pdev)
 
 static void mtk_pcie_irq_save(struct mtk_gen3_pcie *pcie)
 {
+	unsigned long flags;
 	int i;
 
-	raw_spin_lock(&pcie->irq_lock);
+	raw_spin_lock_irqsave(&pcie->irq_lock, flags);
 
 	pcie->saved_irq_state = readl_relaxed(pcie->base + PCIE_INT_ENABLE_REG);
 
@@ -1316,14 +1317,15 @@ static void mtk_pcie_irq_save(struct mtk_gen3_pcie *pcie)
 					   PCIE_MSI_SET_ENABLE_OFFSET);
 	}
 
-	raw_spin_unlock(&pcie->irq_lock);
+	raw_spin_unlock_irqrestore(&pcie->irq_lock, flags);
 }
 
 static void mtk_pcie_irq_restore(struct mtk_gen3_pcie *pcie)
 {
+	unsigned long flags;
 	int i;
 
-	raw_spin_lock(&pcie->irq_lock);
+	raw_spin_lock_irqsave(&pcie->irq_lock, flags);
 
 	writel_relaxed(pcie->saved_irq_state, pcie->base + PCIE_INT_ENABLE_REG);
 
@@ -1334,7 +1336,7 @@ static void mtk_pcie_irq_restore(struct mtk_gen3_pcie *pcie)
 			       msi_set->base + PCIE_MSI_SET_ENABLE_OFFSET);
 	}
 
-	raw_spin_unlock(&pcie->irq_lock);
+	raw_spin_unlock_irqrestore(&pcie->irq_lock, flags);
 }
 
 static int mtk_pcie_turn_off_link(struct mtk_gen3_pcie *pcie)

-- 
2.98.0.rc2.307.g244b56dba8-goog


