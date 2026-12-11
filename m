Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D408606A329
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pi6UEMph;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TDwH4TpY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d2DugLdABRRmIN+Go+QBGIWPXmnfSbMYjb5qsfflB0o=; b=Pi6UEMph/HcEPO
	Z2XKkMDsuiwK7EBIoimmKJ/VdY1IEi2qa4RWB8/mPd1gmF1+zHITt1p6xd6ULPxrxEZBpPG+l454N
	5u/quTcZRDh0HUZyO36QnIdZdSKw5FjIeCpxp3t71I11fH3yr7iLIHacBjdBTQQwhjGR4vSqBiK1R
	sAVRpNUlz45vSAJ2byXv0GsqleWkfWH6zJaK14DWyIzoQMLFHoocJtz4lHJj5VNDG8iaxzRWIovhA
	tJ2Ezy2vzydarqKvVw/Jw12UjM6GOy10mM71UyhPc+pZ/b9+SbtJ8JFkGhYfwV8Dj23I7StAaAiw8
	+FkwYEznMklSM8OgVMZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpkx-0000000H2LF-3x4T;
	Fri, 11 Dec 2026 01:49:07 +0000
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpku-0000000H2IB-1DSV
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:49:05 +0000
Received: by mail-dl1-x1235.google.com with SMTP id a92af1059eb24-170135e43c7so1193321c88.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:49:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953743; x=1797558543; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d2DugLdABRRmIN+Go+QBGIWPXmnfSbMYjb5qsfflB0o=;
        b=TDwH4TpYJdjPLOWGFj4fA7ro8oIvhNqQJwe++JM2c4ruwYNS7lSKocpHTz3FTcm5og
         viwbR9E0epERP+aV7FSj0ieD3G6m8vUWVs/Hb8ZQtNQexPNI2T/me8WohsU+oF6EUYqB
         ZMDnm7G/u4uhwewz0uf9LhQwcJE/emWZjXB7w5BYQzHFrStoDzgomhaRa2uQYPqax3l4
         3td6FQFmgIBk0qpaJ7Wky11aFp80OEe/N6/LnEoJeUUY6gqfzLNwRXjRq3AVq4jojsUY
         N+VRDcCjBQoZq/AXqZrboBx52tM576UpXHURQXHj1ECe0KR793yiVvkn7CddfmN5Q8qe
         QUQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953743; x=1797558543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d2DugLdABRRmIN+Go+QBGIWPXmnfSbMYjb5qsfflB0o=;
        b=lWUrBVnPaQvBqchF7vqK6iy7lziuhDN8iesapTkK0fI+EY+HFD60b0y7k9sFHEZj11
         3XNixwqTtzkCYEX70jxwRxnby7qgiqNTjFKXoBTxpoSpsqD3ZoQ89vqmWcbqb9q4Nts7
         fLlC/27I+54FKC6ojdj8YJVvFXMPUxcgUP7Rto5H3Pgokl8O3vHP8LY6EgD+uuSwMXjy
         lIlop9uLd0GlVDV1CLidZ3i1AGsN48rgbTJJl+7Jo+qqNujNfjLmBqmchQctJF//5dxf
         YRhr+FYZhVGzzfbgsBZrGulqmK+s+BXFxh2WOkzwWyTZaDkD1HuWMfLHSQvOgQSoL3kv
         uO1w==
X-Forwarded-Encrypted: i=1; AL+hErF4a10i7CMS6HlDKo6gKszhqxakiE2flt9AKBZTEYaVmFIQ1O2PGjO9KrU1TWG920jeXJEP12IIJBRmW7x9GQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8BUDqITqO7wSoJiKGqGzC6rP3PaDKOJ7P2bgEImz4LZD9zRzGU
	/L+sRleh/tuNupKmPvmBIgjMCeGQ0QE4XRSIat4uggtRDoZFncCgcWaZ
X-Gm-Gg: AZFdTZf5Et+gYgRS7v+QOfEeuhtvqYxTPFVb6blwJJLl7O6Q0STssUacZGB2bSbVCIg
	53lIJ4SAAzhl9zIt7iiYJZJno9M/K94BsrcK7ntILTm2kXzjg6clvLRncUeS3U6dE8pAAoI3cMf
	ZxLd78a81qU3tjrEtc492kfY7cUfb+ezl0I6apW+yfhvtOeUmKzqBqgMeaqJ+TQ+Wz4QcIX8C4Y
	NTarMQnqHoUlo/z9FX+W0bxy6c+BTOzDQbDtt5gtT07FdgYQD9enTphOH2jM0c8OM5LEo/4qVAz
	ctKlatPREoJ5Wn02rPM6/hUotfuEyRp8x++0pFDvzNO6Lb0RGAVKErMv37/ZxGu/Yqt0ax6uHIX
	jtwpubDPeEf7SftJMTWDaR76T62jMJaG3dKZhVPpsHOBwKDm4S8AszYjy12ibXBsl+cpZYzUy5Y
	mem2iX5Q6i09OTFjGd//quR9lYtmQApd6ACzWvZGvLJCnyQ8bK7kjHYFfNOQKtGcL7n4evinNy1
	322qgCUXxQmqJev9Kdh1t1PzWGT58rq3UhKD8SN7uFJGlNLYKRT7Slgox8zkoprvSIBu1PDIAEs
	tyfb4khyd6la0A10bWRjHFIkuveO/NaPPpBc5BZc+MrclfDrnUYn7lq62g==
X-Received: by 2002:a05:7022:b157:20b0:1b5:c3a5:3e6 with SMTP id a92af1059eb24-1b614ce95e3mr1258584c88.0.1796953743338;
        Thu, 10 Dec 2026 17:49:03 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c27e80sm393283c88.10.2026.12.10.17.49.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:03 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org
Subject: [PATCH net 2/3] net: airoha: autoremove offload provider device links on consumer unbind
Date: Thu, 10 Dec 2026 17:48:51 -0800
Message-ID: <20261211014852.2956651-3-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211014852.2956651-1-yyh94306@gmail.com>
References: <20261211014852.2956651-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_174904_453674_AFAD0D94 
X-CRM114-Status: GOOD (  10.27  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

airoha_npu_get() and airoha_ppe_get_dev() create managed device links
between an Ethernet or Wi-Fi offload consumer and the NPU/PPE provider
(for example during mt76 PCI probe or lazily from Ethernet
airoha_ppe_setup_tc_block_cb()). Using DL_FLAG_AUTOREMOVE_SUPPLIER
keeps the managed consumer dependency alive after consumer probe
failure or unbind until the supplier itself unbinds.

Use DL_FLAG_AUTOREMOVE_CONSUMER so the driver core tears down each link
automatically whenever the consumer unbinds or fails to probe.

Fixes: 23290c7bc190 ("net: airoha: Introduce Airoha NPU support")
Fixes: f45fc18b6de0 ("net: airoha: Add airoha_ppe_dev struct definition")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c | 2 +-
 drivers/net/ethernet/airoha/airoha_ppe.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index 41e3d0d19..2aea420bc 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -630,7 +630,7 @@ struct airoha_npu *airoha_npu_get(struct device *dev)
 		goto error_module_put;
 	}
 
-	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_SUPPLIER)) {
+	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_CONSUMER)) {
 		dev_err(&pdev->dev,
 			"failed to create device link to consumer %s\n",
 			dev_name(dev));
diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
index f5369c457..43542ce73 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -1565,7 +1565,7 @@ struct airoha_ppe_dev *airoha_ppe_get_dev(struct device *dev)
 	if (!eth)
 		goto error_module_put;
 
-	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_SUPPLIER)) {
+	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_CONSUMER)) {
 		dev_err(&pdev->dev,
 			"failed to create device link to consumer %s\n",
 			dev_name(dev));
-- 
2.43.0


