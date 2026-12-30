Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1393606A687
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 15:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M4BsbXhg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XKONiuwVnRRu+F9xtRzZhvIDqbgL4iDxfKozc89gOAE=; b=M4BsbXhgbLfrvp
	6DlZ7ChZRLhyosoPbs6X0mSvSwP+/7H93KyHP4X5zy65251PtHBvCvk6aEo+dYmv53z4+h+cbpd33
	eKQpyfVGRAISB8PPpRnFVgyYU6h5eUh+PeB8qJwJ49kPtzj4+LVR7T92P7O0sZWtj855mfw75qbWB
	Z8EXLTeAaGSrQz6K5fxKOQdbNaiA1scc8G209/jM+olHtQ45/chFEwQd1kZLPaAErAZUlnSoQP/Kr
	U87Q8Cw4moKmTljwK9XTTqZ1JY7mLHpzRbs0IFCf+exzd0c1KC53rMZWB5gvuqdu1zflGAg7oNBDT
	SF2XRc9XiMOSKI7zj0Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivNP-00000005wwU-2xL2;
	Wed, 30 Dec 2026 15:14:07 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivNN-00000005wva-09Q5;
	Wed, 30 Dec 2026 15:14:06 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 8FC7B20076;
	Wed, 30 Dec 2026 15:14:02 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	ChiYuan Huang <cy_huang@richtek.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	ChiaEn Wu <chiaen_wu@richtek.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 0/2] mfd: mt6370: Allow boards without indicator LEDs
Date: Wed, 30 Dec 2026 17:13:51 +0200
Message-ID: <20261230151352.19935-1-erik.inkinen@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <l_QN1-_Peus6Q8ZQVCQeEjqrAfyrKgFEbjDtI29JMvL2OZYnybtf7Y2WX3nySqtw0LVFdCVtAULRI2Z0OCX4eYIthWQ444nz2CCsqzp305o=@protonmail.com>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi> <l_QN1-_Peus6Q8ZQVCQeEjqrAfyrKgFEbjDtI29JMvL2OZYnybtf7Y2WX3nySqtw0LVFdCVtAULRI2Z0OCX4eYIthWQ444nz2CCsqzp305o=@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_071405_233002_AB1A71ED 
X-CRM114-Status: GOOD (  13.30  )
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Roman,

Thank you for reviewing the series. I included the Devicetree
maintainers and mailing list in Cc. Could you please clarify which
recipients you would expect in To for the binding patch?

> Are you sure the chip is physically present on the board?

Yes. On the Volla Phone, register 0x00 at I2C address 0x34 returned
0xe6 on five consecutive reads. The upper nibble identifies the MT6370.
I verified that flash channel 1 drives the rear LED on both phones.
On the Volla Phone X, I also tried all four indicator outputs. None
produced any visible light.

I should have been clearer about "downstream". I reproduced the probe
failure on both phones and tested the same driver change as patch 2/2
on both. The kernels were based on v7.4-rc7 for the Volla Phone and
next-20261218 for the Volla Phone X, with out-of-tree board support.
I tested the standalone series in User-Mode Linux (UML) with a
simulated I2C adapter. I had no board with indicator LEDs fitted.

> Perhaps, add mt6370.dtsi like most PMICs do, include it in your board,
> [...]

I agree that a separate check for each unused function would not scale.
I tried adding an indicator node with status = "disabled" and no LED
children to both board DTBs. That cleared the missing-indicator error
with the existing binding.

In UML with CONFIG_SYSFS=y, the unmodified MFD core skipped the
disabled indicator and the flash driver bound successfully.

I did find one exception. With CONFIG_SYSFS=n, CONFIG_OF_KOBJ is also
off, so the kernel drops disabled nodes when unflattening the tree.
In that configuration the MFD core registered the indicator device
and the RGB driver failed to probe, just as when the node was absent.

Both phones use CONFIG_SYSFS=y, so a shared mt6370.dtsi with the
indicator disabled by default looks sufficient for these boards.

Would the MFD and Devicetree maintainers prefer the shared .dtsi
approach, leaving the CONFIG_OF_KOBJ=n case to be addressed separately?

Best regards,
Erik Inkinen

