Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660A6606A330
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 13:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p4P2L7kA;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Q7Uq58rY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IacrpnM34iS3psBvpgWPo4+li+vhmAaOuOhvof7fEA4=; b=p4P2L7kATBkZn8
	7vnBl9mdNZnD0Mv4Gimcf9CDbjRgvJ5pclokvJNYoFd1qrVgmYGd8j3jllJ0qPpIJFZOw8kS/5WZP
	OqYehtRyJm9R82YOuxp9j6Y0xZnEiQn/8SRVmWD4Y4iOgwPAQ+fQs9vUKrsj+A2q51eZiwpyf/4/K
	NEbMzfmfGeCqmitvY9lanYTI0zlcURammdZ27U1k6VhhoXBG1fqJJKftU395ILHhVmWz2IRrbshmw
	3ckYwen9tmELT65dCKFmX6+Kfw+TT8wJryozGLJvUH+NXCpQaA614uAwH1l3uYHnfCmCrA78J5xxU
	Q/bbCbSuyRrr5B0jt8EQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6Va-0000000EfmK-02iG;
	Thu, 03 Dec 2026 13:05:58 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6VQ-0000000Efj0-1xg0;
	Thu, 03 Dec 2026 13:05:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796303146;
	bh=f9PpVR01I04I+Gpg4lV9qQGrZkY/nZiDF/V1WcsSbq0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Q7Uq58rY3BZBzDwrJ0FSOnIwW68qKsSKJpEcCcnx+1sEgwdpGP0u0WzCuy8yLU/cs
	 roAzGVb901D+4CXZz4p+fUkhd2apPGGkspX+ZdIntPH9zFPAJD/vWR3eDZUKkmU4zu
	 uqJopktQovk9vHX73x2RBY41mDTimy7BKyweePST7nycXO5pFts1orYMo0pdYgWVzm
	 ZKnMmzsNNBkecBKI1K+6ij9oNBgXcgNGO4V3Wg4H0S4TBvT9xjZmsSWnqrbiwQhYWV
	 m0loJJ0F0e3cNWYrDa4u5hTX4LzR6xOcibsUUi3JdKNhaoTbTE3i9wm16EjoKPvOKw
	 382xQhDyvOmkg==
Received: from johnny.home (unknown [100.64.1.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: aferraris)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C911017E0311;
	Thu, 03 Dec 2026 14:05:45 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Thu, 03 Dec 2026 14:05:38 +0100
Subject: [PATCH 2/2] pinctrl: mediatek: mt8196: support PCIe functions for
 pins 169-171
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mt8196-pcie-pinctrl-v1-2-3ad964dca8a3@collabora.com>
References: <20261203-mt8196-pcie-pinctrl-v1-0-3ad964dca8a3@collabora.com>
In-Reply-To: <20261203-mt8196-pcie-pinctrl-v1-0-3ad964dca8a3@collabora.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-gpio@vger.kernel.org, Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1313;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=f9PpVR01I04I+Gpg4lV9qQGrZkY/nZiDF/V1WcsSbq0=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrEWknlnvfxcaYZc3WFyBxtLtnammgtOOWzBs7A
 XocNxKtv0GJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCaxFpJwAKCRDT67WWa7mR
 lg0cD/9KsdPpWKImRegm1+R4GYI79lA/ztG/UrlSP88eWkALsqzb95PlwRmH1eJo2z1GLpHg8gZ
 NxyTCrtNCM1Fl0O2m/dqooSuLk3zRXDqMJ0QB8yDpGmduOGMAXb7LP+2pG/jSh5rgOgFyU8bKKj
 yxDPcTe3lotcURjhXNy4rZT1snOqoOUku8nzYFqh20qto8wimPnIqtr5V2XGMH1IiSaTKBRGXll
 iM5C5JUdfOnDnZ/cebQlMuvaKB2CX/OD7ZPHbj2sIuvOHfKGnrWkQrE6sn5Rr7kJrgCZE8W54fc
 hNnQA+MhekbSTgAMxzS1uCNK71Kpd3/8tICxmN4jUvLuEAVOKLFH0n9HjFwnsRoIKfkgdNG94x9
 qEJFjuxhX7bZz7l1KdlsdTMOHs8c5swgXWti2eKsjzuYecq2cOg9V5Qc62te9ki2CzneuJSUlK3
 gc4do4KZlc3Djo6KUeqB00I4U2dIU8gs+zk3F1dqmSen+Lz/F56Wa7nv4y9mfbQPs1DRkFWMFwF
 xX+wADHZK77wgOy1Aj4xEgF/V620K7dSA3GGV67V7fXV/DIRR45FnULJ+85MfGuqDPxGGkfegXr
 iO973WkMVVNKYyBsbvEkSzYnu5V5dy1dGWvOmqqQ+rpwEfiFBV658v1uhqZWI2ThK6/9doa4ERC
 Zzn6hL1RZEvZeQg==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_050551_125420_66F74C41 
X-CRM114-Status: UNSURE (   9.01  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GPIOs 169 to 171 can also be used for PCI-Express using function 6.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
 drivers/pinctrl/mediatek/pinctrl-mtk-mt8196.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pinctrl/mediatek/pinctrl-mtk-mt8196.h b/drivers/pinctrl/mediatek/pinctrl-mtk-mt8196.h
index c2a7e239a234d..58d7c95d67399 100644
--- a/drivers/pinctrl/mediatek/pinctrl-mtk-mt8196.h
+++ b/drivers/pinctrl/mediatek/pinctrl-mtk-mt8196.h
@@ -1740,6 +1740,7 @@ static const struct mtk_pin_desc mtk_pins_mt8196[] = {
 		MTK_FUNCTION(0, "GPIO169"),
 		MTK_FUNCTION(1, "SCP_SPI2_CS"),
 		MTK_FUNCTION(2, "SPI2_B_CSB"),
+		MTK_FUNCTION(6, "PCIE_WAKEN"),
 		MTK_FUNCTION(7, "DBG_MON_A27")
 	),
 	MTK_PIN(
@@ -1750,6 +1751,7 @@ static const struct mtk_pin_desc mtk_pins_mt8196[] = {
 		MTK_FUNCTION(1, "SCP_SPI2_MO"),
 		MTK_FUNCTION(2, "SPI2_B_MO"),
 		MTK_FUNCTION(4, "SCP_SDA2"),
+		MTK_FUNCTION(6, "PCIE_CLKREQN"),
 		MTK_FUNCTION(7, "DBG_MON_A28")
 	),
 	MTK_PIN(
@@ -1759,6 +1761,7 @@ static const struct mtk_pin_desc mtk_pins_mt8196[] = {
 		MTK_FUNCTION(0, "GPIO171"),
 		MTK_FUNCTION(1, "SCP_SPI2_MI"),
 		MTK_FUNCTION(2, "SPI2_B_MI"),
+		MTK_FUNCTION(6, "PCIE_PERSTN"),
 		MTK_FUNCTION(7, "DBG_MON_A29")
 	),
 	MTK_PIN(

-- 
2.53.0


