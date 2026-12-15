Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E6F606A322
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 22:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=37/J1mSH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eb7am42k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4+TCxVQQGoHgItGZ/o2tzOZCSp/31RQPFD2wF3C+9Nw=; b=37/J1mSHPIMC2LeUBVV7n8Entf
	QX1ZW/O5G6SeE81DKMbjmeZosTN1LBDK0EnAJbRa6S5WRHxLrDvmjCkMvp6bV49TCoUOcMaWRlgph
	gC62uKVNSP/RYXhQhnAAVA7j6Arv8oSCrgwGkAFua5TBUJ/DWxTxLb4I8DMGsyQKFHTMAmdNvCqmL
	V1HYblUIBV8BYUEtD4ZCPcruU0+B9akN8JzjK09vy/pGBbUkJMtg8DyqahG9cdezE5deXOkYNf+s9
	uwSMA2OfCeSOsyn4C6IvfonQzgJjH/69Fi3tYxTggzCAGA/K54HWW8MnwmEt+dlPmmrikym2WLszl
	AF0mLMiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdayl-0000000BiF3-0EIo;
	Tue, 15 Dec 2026 22:26:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdayi-0000000BiEL-1jXG
	for linux-mediatek@lists.infradead.org;
	Tue, 15 Dec 2026 22:26:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D390060DC9;
	Tue, 15 Dec 2026 22:26:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5895C1F01564;
	Tue, 15 Dec 2026 22:26:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797373595;
	bh=4+TCxVQQGoHgItGZ/o2tzOZCSp/31RQPFD2wF3C+9Nw=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=Eb7am42ky/7BlsGWceRIEELq6hWekrlJWUnYx3zS327tX1vCkh++2DN430szuUZLc
	 xzkZM8RZklSv8VuSIPoXuI2BIQC3Xao7yQ+GWQO5TBIkWRiFwvuvRHL+KnPPTaTwG3
	 w21ZvugAZ14oVZG74oDvmIu0IYmPYLc5V36F2SWkV8Vw5XZOZcIYU33sFPj1M8gZUS
	 FDTzZI5AcoQPkP1kBXUkCy9fNBxqeGEtHtwEDTeXUCPtd+X6Uxj5bGKBE5WJ26rScl
	 yzX7phHQvokXfPsBYoMVuCFuJrYhwfrzSsg5N0jNEUwhgBMr1xpKijwnDuqGI1FUR0
	 jkPLu1FeHVdYA==
Date: Tue, 15 Dec 2026 16:26:34 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Hans Zhang <18255117159@163.com>
Cc: bhelgaas@google.com, mani@kernel.org, lpieralisi@kernel.org,
	kwilczynski@kernel.org, thierry.reding@kernel.org,
	ryder.lee@mediatek.com, jonathanh@nvidia.com, robh@kernel.org,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org, linux-tegra@vger.kernel.org
Subject: Re: [PATCH v3 0/5] PCI: Encapsulate pcie_link_speed array access
Message-ID: <20261215222634.GA2615267@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261112022405.1230200-1-18255117159@163.com>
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 12, 2026 at 10:24:00AM +0800, Hans Zhang wrote:
> Hi,
> 
> This series finishes encapsulating the pcie_link_speed[] array by
> converting the remaining direct users to pcie_get_link_speed() and
> making the array private to probe.c.
> 
> The pcie_get_link_speed() helper was introduced and accepted in the
> v10 "PCI: of: Remove max-link-speed generation validation" series, but
> a few users that were added later still index pcie_link_speed[]
> directly.
> 
> Changes since v2:
> - In pci.c, extract the PCI_EXP_LNKSTA_CLS field into a local
>   lnksta_cls variable in pcie_link_bandwidth_mbps() and
>   pcie_bandwidth_available() so the pcie_get_link_speed() calls stay
>   readable.  This addresses the readability concern raised by Ilpo.
> - No changes to the remaining patches.
> 
> Changes since v1:
> - Rebase onto v7.4-rc1.
> - Use pcie_get_link_speed(), which is already exported and
>   bounds-checked, instead of introducing a new to_pcie_link_speed()
>   helper.
> - Split the pci.c change from the other core conversions, mirroring the
>   split between v1 patches 1 and 2.
> - Convert probe.c's max_bus_speed lookup, which v1 missed.
> - Convert the Tegra264 and MediaTek controller drivers, which were
>   added after the v10 series and would otherwise fail to build once the
>   array is no longer exported.
> - Split the two controller conversions into separate patches so each
>   driver can be reviewed independently.
> - Make pcie_link_speed[] static instead of only removing its extern
>   declaration and export.
> 
> v2 series:
> https://patchwork.kernel.org/project/linux-pci/patch/20261108094034.679945-1-18255117159@163.com/
> 
> v1 series:
> https://patchwork.kernel.org/project/linux-pci/patch/20260315160057.127639-1-18255117159@163.com/
> 
> Hans Zhang (5):
>   PCI: Use pcie_get_link_speed() in pci.c
>   PCI: Convert remaining core pcie_link_speed[] users
>   PCI: tegra264: Use pcie_get_link_speed()
>   PCI: mediatek: Use pcie_get_link_speed()
>   PCI: Make pcie_link_speed[] private to probe.c
> 
>  drivers/pci/controller/pcie-mediatek.c |  2 +-
>  drivers/pci/controller/pcie-tegra264.c |  6 +++---
>  drivers/pci/pci-sysfs.c                |  2 +-
>  drivers/pci/pci.c                      | 15 ++++++---------
>  drivers/pci/pci.h                      |  3 +--
>  drivers/pci/probe.c                    |  6 ++----
>  6 files changed, 14 insertions(+), 20 deletions(-)

Applied to pci/misc for v7.5, thank you!

