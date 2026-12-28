Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A499D606A682
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 10:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HqWevu0T;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=jy/uyK3p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c/+8Ig55H8y5RMbWDRdVbg+7BVHuzn6pJ02NjN0uW0E=; b=HqWevu0TK/I2lWP+erY9BGeJ27
	Lp7R53pb96S3i9eTrFPaQJdVRwWlX+ZS9si07Wj/YFJqnaM8wWSDzdy3b+u4JlIZdRsSyEFPVw2ID
	4phbuaT5niJkeiVynZbRnEQ8fSTIPV7pdS0xWNdInW0ZRR8ff8OiT82SHXX8+vMZl2cnqXFLrXcP8
	yXbvnjWcu/Wu6M7ndi/hDc/fD3O67Qez01L6RRMzLBLea1Ua9c8XkSCY+j/tdylQ0kdKVqpC+WsAY
	1/L8M/6ByvBWbncZbqY37afWpu8F6UruS+i+J1mvpe8sbo53iMOgy45GoRffwDx3EdYRTFHQibjAs
	M/ygFrPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8MZ-00000001xZG-1caA;
	Mon, 28 Dec 2026 10:53:59 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8MS-00000001xUX-2KS2
	for linux-mediatek@lists.infradead.org;
	Mon, 28 Dec 2026 10:53:54 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38d387cb0a3so1635907eec.1
        for <linux-mediatek@lists.infradead.org>; Mon, 28 Dec 2026 02:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798455232; x=1799060032; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c/+8Ig55H8y5RMbWDRdVbg+7BVHuzn6pJ02NjN0uW0E=;
        b=jy/uyK3pt/fsVoBkb5KBiIySRoPe9AVAQrP4Sjik2yzv33GhoKrC7eQxf2f8vQooRb
         ulGsX7FufyJvqJcvjvoYSzR84UqUp9u11Km5Kp+gA75SBvturqLZAW3gA2t6VzwpLQMf
         jqrb/I4h9S6X/1JPZFDSnOMKaPhxq016+tB3c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455232; x=1799060032;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c/+8Ig55H8y5RMbWDRdVbg+7BVHuzn6pJ02NjN0uW0E=;
        b=ByNiOA1TzaVBJsCN3VhqU2EDPjXJRq09FWEVFZhgF9uuwKyj7OB7CKC77cp9h+fZGN
         G3Tj02STFty6GaS5NdJjfSkXhkE5Yr8ExDVNnhPqU5sQ2gy413ZjVGczLaSHVLMt2/jI
         BNVUFtXqIXg1CWAen0DERr/OmiBlAJWuv1zl0YBK53FgI3zukuO9xuTxIBJae6C7B180
         3NbY159xOlrf6U2Ic80+kk+WGU8jPSJRewNSjSVcrB+NLRoHndZvsPXZXZJv6EqQGuNH
         bz97auCparlBt/4cH1eJ8yIXLhLGrJGTSpFCNMWBBRi6P8U4L/KgukFzdC7zZpkI+cwv
         ixFA==
X-Forwarded-Encrypted: i=1; AL+hErFK8veuMg+r1AOxJ+CAnEcTAB76IlEeR0FYUyHVPvdtQvq36SU2DqzdsrdoNifDL8RYcznKX+9zva5Ur+6j5w==@lists.infradead.org
X-Gm-Message-State: AB4q+uHeEkwj+J7AEgE5DDUFZZ5sbnXRtJwLjY7abI98JwSbYUos6cKa
	h5toS0H5X/nUsH6qmYZWBLJyO8gDiOiQ3zvR63IUSaL+kDYjkzbNTG3TBsPB1v1Tgg==
X-Gm-Gg: AZFdTZdnf4/lzIw91eStQIMOAqmdT52iQ+jT6pCJcyIcF7Q9zs5i0Y2+oqhCjsnalLc
	QPRs+K3I4gPV/3N13wGoNw3cm3y3wLDIMbtKZA4f9DBji1C0uKOfYuCLHDGcfvFRNXW5em3lV27
	ASdwPQ2KRgiRBuYuKiloDa8Xj+JrjeJbleVvcCtSVHZryN7z78E7zr3qay5ekNeSYK9kVayy9et
	aTpsbU/xlxSfKA/8gme72jHub79UQ0MKZDkYwyX3fR2KV2zHG19zbkKhL4HFc+4OfDbfneYpkNv
	EWJIR9gCZik+98sklUXwScppHCATFOYEvZytMaWt8TIh2w4c2CfTr7po9yW4FUaDjhgqbT8cFtw
	16FBd0mHhNrS/JaGDU0S+PtzsVg2K8h10m6Qi1eP66sJyqexSHRyODKZ6cjKD2u54U81w4rR77d
	NS0DMDn2vRlKCEU8ZkM+hqprLQN0QnX6vhfk0LK1NTFBi6SI3cCulPzI24HUE5hWelDicGxqj0g
	HRLbEVn8sb3YeQHvdltT5ijS2h65IMFo7i46Ig0lzy01aRVj72P3/KPUuwGkTs9ERcSfMJ9Jn1c
	rUkoo4yl9cBezdJxBJ0Yij97DXhCDmxfMIttwr2ZW1z1W2IOSXP8mcV3uvPx5qpzt2zGB96pD4K
	ZLDPfHVEk51eXdwtxxNnK0W647cNIPCJW4mRWRmF8
X-Received: by 2002:a05:693c:8604:b0:38d:289d:b304 with SMTP id 5a478bee46e88-38d289dba0dmr14137506eec.1.1798455231595;
        Mon, 28 Dec 2026 02:53:51 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (244.140.236.35.bc.googleusercontent.com. [35.236.140.244])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm21674342eec.17.2026.12.28.02.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:53:50 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Mon, 28 Dec 2026 18:53:19 +0800
Subject: [PATCH 2/2] PCI: mediatek-gen3: Allow MSI and INTx IRQs to wake
 system
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-2-d3adc44b5934@chromium.org>
References: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
In-Reply-To: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
To: Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_025352_617542_4D725AB3 
X-CRM114-Status: GOOD (  10.90  )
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

The MediaTek Gen3 PCIe MSI and INTx irqchips lack wakeup support, so
enable_irq_wake() fails with -ENXIO. As a result, pcie_pme_suspend()
disables Root Port PME interrupts instead of arming them, breaking PCIe
wakeup when the controller stays powered during s2idle.

Set IRQCHIP_SKIP_SET_WAKE on both the MSI and INTx irqchips. These
irqchips have no dedicated wakeup mask registers, and all supported SoCs
route the chained pcie->irq directly to GICv3, which already sets
IRQCHIP_SKIP_SET_WAKE.

Signed-off-by: Fei Shao <fshao@chromium.org>
---
 drivers/pci/controller/pcie-mediatek-gen3.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/controller/pcie-mediatek-gen3.c
index 6c1e124e72a4..4ad4e3b5d5c5 100644
--- a/drivers/pci/controller/pcie-mediatek-gen3.c
+++ b/drivers/pci/controller/pcie-mediatek-gen3.c
@@ -613,13 +613,26 @@ static int mtk_pcie_startup_port(struct mtk_gen3_pcie *pcie)
 				 MSI_FLAG_PCI_MSIX		| \
 				 MSI_FLAG_MULTI_PCI_MSI)
 
+static bool mtk_pcie_init_dev_msi_info(struct device *dev,
+				       struct irq_domain *domain,
+				       struct irq_domain *real_parent,
+				       struct msi_domain_info *info)
+{
+	if (!msi_lib_init_dev_msi_info(dev, domain, real_parent, info))
+		return false;
+
+	info->chip->flags |= IRQCHIP_SKIP_SET_WAKE;
+
+	return true;
+}
+
 static const struct msi_parent_ops mtk_msi_parent_ops = {
 	.required_flags		= MTK_MSI_FLAGS_REQUIRED,
 	.supported_flags	= MTK_MSI_FLAGS_SUPPORTED,
 	.bus_select_token	= DOMAIN_BUS_PCI_MSI,
 	.chip_flags		= MSI_CHIP_FLAG_SET_ACK,
 	.prefix			= "MTK3-",
-	.init_dev_msi_info	= msi_lib_init_dev_msi_info,
+	.init_dev_msi_info	= mtk_pcie_init_dev_msi_info,
 };
 
 static void mtk_compose_msi_msg(struct irq_data *data, struct msi_msg *msg)
@@ -785,6 +798,7 @@ static struct irq_chip mtk_intx_irq_chip = {
 	.irq_unmask		= mtk_intx_unmask,
 	.irq_eoi		= mtk_intx_eoi,
 	.name			= "INTx",
+	.flags			= IRQCHIP_SKIP_SET_WAKE,
 };
 
 static int mtk_pcie_intx_map(struct irq_domain *domain, unsigned int irq,

-- 
2.98.0.rc2.307.g244b56dba8-goog


