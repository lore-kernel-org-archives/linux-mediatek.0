Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CAA606A685
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 12:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4eJY8HjV;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=TVrSutLu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3X+9kGq7K0+0j95iUcdNynNBQtar+jWu8Q6iax9iVRo=; b=4eJY8HjVQiUl9secrR8tTFb9Fk
	k+EJedbnNXWLk2CZwfjS9jv6E65wCB3O5kC3vwbrTYtdq0pl4o/M7wWbLj3asqiCGtrXpshwD4BE8
	gdiwRkoZSAzI0wVgGfZCls9PbZyRcXyT7kt0lSVDjpZQu7cI/K0NaDXIzr3GRDQSzPZA8XeQJq0yH
	kEEAM8B0WMG/f4mqf4F11rqxpzB1fNfSX0P5Sd4FiZoYnBqX3REhZ1gilXYeEW10JRIo/jupA7X6G
	LcN3rzE6er3Gf82SBOv/+H6CWCTMvuYbTveJPIIzvRrwGudUtaxvyTQ2vfHfBN5ioo3gugr5kC8WC
	GfjG9cDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitA5-00000005eEI-1e9s;
	Wed, 30 Dec 2026 12:52:13 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitA2-00000005eD2-1WjB
	for linux-mediatek@lists.infradead.org;
	Wed, 30 Dec 2026 12:52:12 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso51283515e9.3
        for <linux-mediatek@lists.infradead.org>; Wed, 30 Dec 2026 04:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798635128; x=1799239928; darn=lists.infradead.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3X+9kGq7K0+0j95iUcdNynNBQtar+jWu8Q6iax9iVRo=;
        b=TVrSutLu7t/p7IMzEAEkuzn0KlqmCL4cLgyk2+0JzJiVUGSK2gwZ+5m52yqZ2ZTXRr
         wXwr7N4CfBHN6DhNncYdCx4UpHeSUjYSt62HHKpN3Vk2kDsJDDPxH3NOA+UjL5F9neAN
         q31AQVEiUkh47Y8TBi2vtlV+++j6nKcskUHl8UYyeL0I10WNbmz5tylAnaxwbZAfmZI8
         iTnjGcXRKgcRFFdDSPANK2U97ICZruLdtsj9sUWTUJYXJDcHAW5TN6GbStqnz4bd914m
         P/nBOdlhtCDeDCMgwiFEphm8tNyLBClDFy9FE1SYf2bnGlyTiPeCn8of+3yUm7ZsrJeo
         rMDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635128; x=1799239928;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3X+9kGq7K0+0j95iUcdNynNBQtar+jWu8Q6iax9iVRo=;
        b=qI1aJnNtcRX90j+E7VVof1xF6VMmhDUjwyBp93Ly5knFG71OssILuHvyJaDGx5ZPzz
         U942INldgVB2DCE/G6mRz1PADorEM4uP50fSU2RFrFQQB6X3dVHXr+w5h+b/b6guAafQ
         hAJP0NrUEbGlWtPPT6iBkxez2ufceaUL6uZMVC5I5Le+pIr+F0KDWrSGy3DQZrCe8X21
         iAUFfx3PfQJgtJQ+Ipt5JF9WXWTWZiu5wErt/LLb8+DV8CqoIIduMZuFAleWADPmtzpH
         RRX0ZVu8fMt+tTo3GKZulUAv71nLn4EqyJqpJx3OZwRwaqiKD8YGvk/dLmR2aEvvjKTk
         5T5Q==
X-Forwarded-Encrypted: i=1; AL+hErGczwyTMj9JCObPLAZus85iHP/BIfWbwVfgMX6nvcTHjtbhxHX6sNaGckUg1KizMajJUGRlRkAf1xRnuku/4g==@lists.infradead.org
X-Gm-Message-State: AB4q+uF+mHNA6wR3H9SBO94cYPztK/HYylYzATVmwYA3EE7ScHcPCUtJ
	qa3bGubDopxCDr6C2esWAk+begJd+4ZGU9Uzsr6c4KjUKjutT+yjRYTrB31VpZi8bpM=
X-Gm-Gg: AZFdTZdV2/4M9FL6IWO75eQEnpRaJHQ4W9yZOlx4XO3qld+Fsf0q6UmY+tKpu4kWhsL
	acNN2H5lVVAeyeHRJpeo/+GTM1lTvYK602Tgr9p91Hy7X1+Wk+Tv0sAWFi3J1H5FUqMhTAlqcrt
	qJwoM0C6WwPVY1zKkkAy7GbS5TIAArEUbMs2wv5EpcfxTJuQpzd9O+OPhKs4xFUTYUl84Kp8SaA
	aY/Zd8GLGp0WA08XectIbcosZXTcOwVBpT8tvYc/n0DMu9B4SKLXJTjy4AR75KwbYe6gDb1Yt8O
	aFovquO6qh0oQg5g3AzUGpYcOExPHOQUr3gGjXw9C0yDsK1g26m0x87uewFLoB/itfqYnE+8Jwd
	SsU+WNe69V4BCZB9bTQMYWUTBBMOHdVjlS7lK1cXh97Y72ElqRTt9mIvZ9lEAJ40txO+s78Snm4
	qQVdfqS0yo9XRSgTpDl5HLOF3EpyqChRLtN4GOC6IyjbSL8zjQMeeH6wYycUZhhBexNcw5woz22
	cPeaN+XX3A/zz2qUBty/6D/xtzurN+zdgJu3V2Z1pX4sjqZt5tCspbadNaGRjC0xOMWniB+dXAl
	xf83xymNbSQAA0w4PGCDxsOgbGSC7dlQRjSkHNH7
X-Received: by 2002:a05:600c:1989:b0:4bd:ca2d:63fe with SMTP id 5b1f17b1804b1-4bdcf8b782cmr402258905e9.7.1798635128464;
        Wed, 30 Dec 2026 04:52:08 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm735243605e9.11.2026.12.30.04.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:52:08 -0800 (PST)
Date: Wed, 30 Dec 2026 15:52:04 +0300
From: Dan Carpenter <dan@pereq.eu>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] regulator: mt6373: fix error checking for irq_find_host()
Message-ID: <azT-dH3nThxVDEsX@stanley.mountain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_045210_406366_64B0D1D0 
X-CRM114-Status: GOOD (  13.80  )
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The irq_find_host() function returns NULL on failure, not an error
pointer, so the IS_ERR() check never triggers and we dereference a NULL
domain on the next line.  Check for NULL instead.

Fixes: 688326acd545 ("regulator: Add support for MediaTek MT6373 SPMI PMIC Regulators")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/regulator/mt6373-regulator.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/mt6373-regulator.c b/drivers/regulator/mt6373-regulator.c
index 780c51f2f4f86..a4ca53ed78581 100644
--- a/drivers/regulator/mt6373-regulator.c
+++ b/drivers/regulator/mt6373-regulator.c
@@ -646,8 +646,8 @@ static int mt6373_regulator_probe(struct platform_device *pdev)
 
 	domain = irq_find_host(interrupt_parent);
 	of_node_put(interrupt_parent);
-	if (IS_ERR(domain))
-		return PTR_ERR(domain);
+	if (!domain)
+		return -ENODEV;
 
 	fwspec.fwnode = domain->fwnode;
 
-- 
2.55.0


