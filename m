Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0618F606A31D
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 03:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YExjQd6A;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTIGJiwt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D4h7npKqYR/oiP+0HdNhqGdkNWbLMaAG7qWD9AFPVBk=; b=YExjQd6A+kYli2
	ubRqjzRz4AZ+YhvUD5G+GlVVOCaQaql9/b9beF8hF1kQs6P9XDAvGnEcncE9hqSGb+jyVtASjirXE
	amR/FtK6YwgE+XqTA2IRSkmqb2tJ2FCLFyOX0IokCo/PYcZZ1Nodl8U1mtWyjb+XPMKFoSgF6Lt5F
	HOTYpwMnp14YRllwjsAMFxlRUByP0Fk99oAxOFoLwKqQsIy6NwfqQLx8XT6C+UABfgm/q+wVHlnci
	XE+Z5lxva06geviFDndTsgUVcU7teHvloIizzzZjkE8f6icljYm/LOqetgpVEo/8rHh8rNc57X8G8
	05KaXG947KrZaC2Ck6aA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeOUe-000000016go-37K7;
	Fri, 18 Dec 2026 03:18:52 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeOUY-000000016fE-45Jf
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 03:18:51 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-33fb4680717so1401279eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 19:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797563926; x=1798168726; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D4h7npKqYR/oiP+0HdNhqGdkNWbLMaAG7qWD9AFPVBk=;
        b=HTIGJiwtVD7Sur9/7gHEygbrg6D6yV0vgyhWS1mUFB22DquVdYSMlcY5h93bUVsSwG
         kcx7yyZDt3TiBrea2i1RKXOo9kcKuYo/NWKypk1mJynmSsyFZ0vxJaj7Njmt4d/cADMC
         hHANads35ospQ0jjyK6DH0zF8GjKqSKHPOEk7rDFP8crjB62dhEnPqAay6lPHNTFdAGl
         +/k9lyLfic8OzlS8leju2G5ELwD0CA+36les+1vA4dL+tFNbGI866DDBP42S0ddRn0EV
         xO3ODATA6lfU2EaLvq37aDlIWvrN0jm8DE9OiKbJpmn7Kt9hRG32MR5BRaFGMAMq7PAr
         Ubug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563926; x=1798168726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D4h7npKqYR/oiP+0HdNhqGdkNWbLMaAG7qWD9AFPVBk=;
        b=PK+XpKNwdYBAtZpFHTOeT3gkJ6IPyoPRMM6SaRyZtfN2jra3+MRbuqgHNzyfk+GmaP
         +ZSmvZ90uGDlACs/Cn2te/jCq+z5VHHE0cUqmtlnD4CiyUDltxXnNpXddQDmbV3/LlIX
         y1ndgeP3Z76+miyRnIH2zWgjUFDxLLOzIjmQHC93hhjMDTUquIk0bf4Lc1M9Co6Lbtki
         3/NAE6MTmqG6qWxcxDsVIsBzWkwesjfX1T2anqn7oSuWKFdz8L2DYiWqJ22KpktcWCZs
         n0z9cWoHOEp4LLe14rlHsoR/RwEUSgVQtV35jEZMXpGjzTUWQ0ZteGXhU8OQP91PTft+
         iwPQ==
X-Forwarded-Encrypted: i=1; AL+hErHUeQMO4DI+clSnMVrY+D8298fu1hqSUfXqFPLxpTcsfuPnay2Z7qVqCpUF2wIwJuarKQuvcluXvmrz33IOUg==@lists.infradead.org
X-Gm-Message-State: AB4q+uG/HASJC4bwzOtYLJ39Nne/oUXW5JVVbPS4TUu1wZJTyeufDXar
	KlPaTZuOqjpKMpO9uPGn8FkSv5LxIYj5DrqQLbwMw6VtygGGOVIDN1xA
X-Gm-Gg: AZFdTZe0R8BmDrIOpd0LSf7RSz/C31UyNXZRr0bGSQDHiVxZaBlmleHg1JN0J0EUnts
	uLNlTWOiCL8KjYab0nidhMckwFP4T1YQGn7qUXYWPSYesIPAAP0RyZy9FA7NBRlLGjTdfLXOkBc
	ZbXSIHQddlkd2LA2asxd1CI08jufbBvbjS5grEBj7VC+lOUhmnNNLoO6Q8sdRb3k0MxHfbW+Ptn
	+9foeaafiGJ5KuguLY8vub7+/autI2Z8bxW8025fN+smgay6TOuJ8eGxCh3DqqZWWO6bOAiW1Rw
	0Enyk/ndqZpQY2NzMY7bFUPpNnxvN1zuSaHt3K53xBYUNvL4hBOm2Kd/ijqpDJnDR0PEDNT0Ij/
	sgI4R9IGE/UXvgc6JoN8N8lUvhT3uiQOBh08pCu9DBHal1mRJNZUIAWW1XC8k3BAUWel1MNqXDt
	H0nRxwT46TpudaRKa9S2pctwFKs/eTstss7TR+T5XeIWuVoUknMfgn7w136SagGzc7E8sh39oNd
	jBqvs8qzRuSwgir6cRvW0SKtuF2G2c+/GKRlYnQw0+RKEdDCnMtifn2Ni5Z+bI3ILTLCW46epUN
	uCGQcLRD2rHHYXu2YpWJ2ckCwyHrIg2JndOD1YEHhN1duq34EGIG2tg=
X-Received: by 2002:a05:7300:8c15:b0:386:9a67:3be with SMTP id 5a478bee46e88-38a72613d7amr5492870eec.23.1797563925839;
        Thu, 17 Dec 2026 19:18:45 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm18099640eec.18.2026.12.17.19.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:18:45 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Ryder Lee <ryder.lee@mediatek.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Hans Zhang <18255117159@163.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Yanghan Ye <yyh94306@gmail.com>,
	Bjorn Helgaas <helgaas@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] PCI: mediatek-gen3: Use controller max link speed for link training delay
Date: Thu, 17 Dec 2026 19:18:33 -0800
Message-ID: <20261218031834.2719139-2-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218031834.2719139-1-yyh94306@gmail.com>
References: <20261218031834.2719139-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_191847_858324_E6F17895 
X-CRM114-Status: GOOD (  11.46  )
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

In mtk_pcie_setup(), pcie->max_link_speed is only set when a valid
"max-link-speed" property within the controller's supported range is
present in the device tree. When no DT speed limit is configured (the
common case for MediaTek and Airoha boards), pcie->max_link_speed
remains 0.

As a result, mtk_pcie_startup_port() passes 0 to
pci_host_common_link_train_delay(), which checks `max_link_speed > 2`
and therefore skips the 100 ms post-link-training delay required by
PCIe r6.0 sec 6.6.1 for > 5.0 GT/s Downstream Ports during both probe
and resume.

Keep pcie->max_link_speed as the DT override (0 preserves hardware
defaults in PCIE_SETTING_REG and LNKCTL2), and fall back to
mtk_pcie_get_controller_max_link_speed() for
pci_host_common_link_train_delay() when pcie->max_link_speed is 0.

Reported-by: Bjorn Helgaas <helgaas@kernel.org>
Closes: https://lore.kernel.org/linux-pci/20261217224103.GA2783223@bhelgaas
Fixes: d24e3fab6ee2 ("PCI: mediatek-gen3: Add 100 ms delay after link up")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/pci/controller/pcie-mediatek-gen3.c | 32 ++++++++++++---------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/controller/pcie-mediatek-gen3.c
index 970efdcf1c..82199be284 100644
--- a/drivers/pci/controller/pcie-mediatek-gen3.c
+++ b/drivers/pci/controller/pcie-mediatek-gen3.c
@@ -488,14 +488,30 @@ static void mtk_pcie_devices_power_down(struct mtk_gen3_pcie *pcie)
 	pci_pwrctrl_power_off_devices(pcie->dev);
 }
 
+static int mtk_pcie_get_controller_max_link_speed(struct mtk_gen3_pcie *pcie)
+{
+	u32 val;
+	int ret;
+
+	val = readl_relaxed(pcie->base + PCIE_BASE_CFG_REG);
+	val = FIELD_GET(PCIE_BASE_CFG_SPEED, val);
+	ret = fls(val);
+
+	return ret > 0 ? ret : -EINVAL;
+}
+
 static int mtk_pcie_startup_port(struct mtk_gen3_pcie *pcie)
 {
 	struct resource_entry *entry;
 	struct pci_host_bridge *host = pci_host_bridge_from_priv(pcie);
 	unsigned int table_index = 0;
-	int err;
+	int max_link_speed, err;
 	u32 val;
 
+	max_link_speed = pcie->max_link_speed;
+	if (!max_link_speed)
+		max_link_speed = mtk_pcie_get_controller_max_link_speed(pcie);
+
 	/* Set as RC mode and set controller PCIe Gen speed restriction, if any */
 	val = readl_relaxed(pcie->base + PCIE_SETTING_REG);
 	val |= PCIE_RC_MODE;
@@ -595,7 +611,7 @@ static int mtk_pcie_startup_port(struct mtk_gen3_pcie *pcie)
 		goto err_power_down_device;
 	}
 
-	pci_host_common_link_train_delay(pcie->max_link_speed);
+	pci_host_common_link_train_delay(max_link_speed);
 
 	return 0;
 
@@ -1167,18 +1183,6 @@ static void mtk_pcie_power_down(struct mtk_gen3_pcie *pcie)
 				  pcie->phy_resets);
 }
 
-static int mtk_pcie_get_controller_max_link_speed(struct mtk_gen3_pcie *pcie)
-{
-	u32 val;
-	int ret;
-
-	val = readl_relaxed(pcie->base + PCIE_BASE_CFG_REG);
-	val = FIELD_GET(PCIE_BASE_CFG_SPEED, val);
-	ret = fls(val);
-
-	return ret > 0 ? ret : -EINVAL;
-}
-
 static int mtk_pcie_setup(struct mtk_gen3_pcie *pcie)
 {
 	int err, max_speed;
-- 
2.43.0


