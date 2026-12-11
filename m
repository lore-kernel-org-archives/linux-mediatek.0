Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF058606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vOWsYIfj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgbVpLEi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ii5aur3RzcHbZQo/53ADHhfkbnZ6JrOIsM97uO395jA=; b=vOWsYIfjES76vcIkr0l6p2i5JM
	nU8x5Ue1VPxZct2VAMYjcrpyWFZJ1yW44bPsS4cuWtB3Uxsl/8ykZ1PwFe37iOYXMcQOdx+s9/Ai5
	9Sfy0h5oqMMfUUn3OTYgJ0Jd9U/qOTRVwG2cmk7w1w6jxoIDNsAA+lwGRteAg+7MRMXE6mRZESnxj
	/Bja+wx9YdZ3WyplIp6vRxNh+HpyL6leYHCeI6xW2s56gdeRO+THzvf5pT8SS+8uaO1qRgPcd0AV+
	O4KG0v01Fp4VOvZXeFJQUvbkHuozAry5E2b0s1e/UO6AEM7H9c6dL8g0eEXFlw+Tq1paO7inKJVbw
	Y8+Y4u5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpl6-0000000H2Uy-2gJf;
	Fri, 11 Dec 2026 01:49:16 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpl3-0000000H2QQ-0LiB
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:49:14 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38692f62b22so347663eec.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953752; x=1797558552; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ii5aur3RzcHbZQo/53ADHhfkbnZ6JrOIsM97uO395jA=;
        b=GgbVpLEicPYsfX4lz1mIfZoJNHhbgJbkWcAhcsPXjIqAdEAleJovu4sUfRg8cPdZB0
         MreBptvTePn3PLPCtoKDt3RtJD3cWbhBwfMnmxVKb0cmyNMGYcz2WGbZgyE9vy2ezK9A
         kvkVhcHuTRamuYArPHV7lxETyWRCdaMHgfz2f2ssVMLww8pXmUnySwggzts0ztvROnwC
         wguNm6e9+azFXDvpxGvzI2R68bJ7AdWC7kdQFgE0+1q11W+1dNYbUSRi7y8gc5c1qVSg
         WU/DyXkGECr8BQ647y4082NLz2vxOHtEufL6hlmEp+18uLRf4efSwOgGFPFHxa5090ND
         B6pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953752; x=1797558552;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ii5aur3RzcHbZQo/53ADHhfkbnZ6JrOIsM97uO395jA=;
        b=jtJ0zb9nTOZqbCnSjuMtmb8a+Ss1FaNjXZgYX5TuwAVXMihOCcw4t4+rQ+1OlY9TGE
         ECTcdiBerT5HmI2IH9OucK+/uXyw/aMX/82FcWRBjO6lce9wiN4r6yuDbh6A4wsxbf1/
         PsLzU27hjQ6YyUZ65Qan/vJX0kpIH663NiuXsMWvNvjZQg/PbNTvJOa4RBKWmp2Ox9fV
         SYmmOxIz9YbmJ3uGBsdqqd3q2QG+JsbJcwuvChoi4zu/G1DV7B1SyK5lcS+9fQVfmfu0
         H1lEszrlXkVVnLaZ6nZf8HbT8a+xHZlfF86Ec+CAQugVoL4/93AV7SUmvTnjlI4u6R1R
         xXcA==
X-Forwarded-Encrypted: i=1; AL+hErHqPSV24vQO7bM8BrlckJwqkBkEUC3PF5H5jiTW4r/z7zdfsmDWAWcjAQrB7T28MgdHW1P728++te31Dkz3cA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGftdPo3IlIL+caO42kraRyL7k4CDBvo5+Fh+bV42rfo+ibWld4
	d73SsKqrjw5aRPlgQMk+tHjKaQg1BgQjQlqywYwIbSdRL4Ytq6JaJhTUbUrGdN4U
X-Gm-Gg: AZFdTZe7+eF9bLM5qtE4+1Lt33yZkW07SSLYN4+NthDfB8mepXAhYB4CLbFZNHASluO
	76nPuLpSkxUcy55kUy+E21gNpPHJGOJC1JNRdoIcVYWMQK8dx9qUCiwOJQ5D7zg1qgMLiPHNGFA
	l9/oJYq8LE70dPhMjqMpz36icYhfY8ljgs8rSZKAVk35G4fmXG82TM/ZPGobWFOPh9EhknPnz8K
	XBU1VDcPVEnPb/BIzRbDsi3Y6IRCeymRCs/T8ufDUXFmZcxbj6Vap6gHFWq6+y49yINJmha58I0
	IUHqmty2K5PWFeOutkiKzQf9zm7aVsen7eCzw8l1zW12fWlXBn/2Auue5Rx0aLPvuPTOhvpB3T4
	2FKY1t7hy50dFi+veJdtYcG72R66TmUhZYldmb8uzIs4RnaYVKT/0X8anLq3oXHAD9LyvZKAt1z
	xgF3YeHq5c9TSuieWNGyRBVlM2xI5vH5fZfhxedpUp8gQG1A6LC2HnZQZ/KbfzngfXbg5KW3P19
	d4s6Z0GC2yJtT0TWeex7Ty9Iv4Ub1MCebA+TJl+aAmvSm1RIBai6mElVQsai5njaRxhc9xwbHcY
	YD5o6CbBQMDtja/a2lsZTrdRVYRW0i8wWbIYFg==
X-Received: by 2002:a05:7300:7fa6:b0:369:fbc1:89c2 with SMTP id 5a478bee46e88-389e35ec4d5mr1139383eec.8.1796953751990;
        Thu, 10 Dec 2026 17:49:11 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e776d434sm473944eec.13.2026.12.10.17.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:11 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Ryder Lee <ryder.lee@mediatek.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	stable@vger.kernel.org
Subject: [PATCH] PCI: mediatek-gen3: Fix inverted max-link-speed comparison
Date: Thu, 10 Dec 2026 17:49:06 -0800
Message-ID: <20261211014906.2957119-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_174913_138181_D4E6C450 
X-CRM114-Status: GOOD (  11.37  )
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

In mtk_pcie_setup(), the controller capability check tests
`max_speed <= err` instead of `err <= max_speed`. As a result, a valid
max-link-speed limit lower than the controller maximum (such as Gen2 on
a Gen3 controller) is silently ignored, while a speed higher than the
controller maximum is accepted and programmed into pcie->max_link_speed.

Invert the comparison to `err <= max_speed` so pcie->max_link_speed is
only overridden when the requested link speed is within the controller's
supported capability.

Fixes: ade7da14954a ("PCI: mediatek-gen3: Add support for setting max-link-speed limit")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/pci/controller/pcie-mediatek-gen3.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/controller/pcie-mediatek-gen3.c
index e2fb6e372..970efdcf1 100644
--- a/drivers/pci/controller/pcie-mediatek-gen3.c
+++ b/drivers/pci/controller/pcie-mediatek-gen3.c
@@ -1205,7 +1205,7 @@ static int mtk_pcie_setup(struct mtk_gen3_pcie *pcie)
 		max_speed = mtk_pcie_get_controller_max_link_speed(pcie);
 
 		/* Set max_link_speed only if the controller supports it */
-		if (max_speed >= 0 && max_speed <= err) {
+		if (max_speed >= 0 && err <= max_speed) {
 			pcie->max_link_speed = err;
 			dev_info(pcie->dev,
 				 "maximum controller link speed Gen%d, overriding to Gen%u",
-- 
2.43.0


