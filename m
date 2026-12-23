Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B715A606A333
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 00:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NOFGTy/k;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=DAdeOpX+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:Cc:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q7+U1wSN8EDEX6GNJPdde3IReJtcswL4GwGB87FncIY=; b=NOFGTy/knbQDWp
	ibCuUTrEC9NuWt+e1y1wZEx6o8JrOgH/XQZf4Hjg61zod0EkOUcJG4+vNFkPSXuMp51ELPmqWFwXm
	8BL67ze4383bI+X2U8Atvmg0NdSO4bvpdDdx6nSjcOqoqYRgAdZDdBy1646Gr75Dm9P13HIJohy44
	Z2aKsNtYV8b4DzbbpnxcPtXDaZGRN4KQYwpydNUbULJjEUilQsCqan58oYtjDtcNsWYDVwpGs8GR3
	7ko9QlV3dPQOBIeHPdm4717fQr6jGJl/Xhkkbf0XruX5m3ppXLVG64uU4eQS9nSP4wNIhyycPNXLo
	AHQUPZii4yAxzx8fJyaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgAXR-0000000BtTC-1KLk;
	Wed, 23 Dec 2026 00:49:05 +0000
Received: from mail-m128162.netease.com ([103.209.128.162])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgAXO-0000000BtSk-0CMn;
	Wed, 23 Dec 2026 00:49:03 +0000
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71e506c7b;
	Wed, 23 Dec 2026 08:48:56 +0800 (GMT+08:00)
Message-ID: <9faf03ba-ecc9-44f6-ab97-4d5e84e5fe09@rock-chips.com>
Date: Wed, 23 Dec 2026 08:48:53 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, linux-renesas-soc@vger.kernel.org,
 linux-rockchip@lists.infradead.org, imx@lists.linux.dev,
 devicetree@vger.kernel.org, clizzi@redhat.com, aruizrui@redhat.com,
 eballetb@redhat.com, echanude@redhat.com
Subject: Re: [PATCH v14 11/15] ufs: pltfrm: Add a flags argument to
 ufshcd_pltfrm_init()
To: Larisa Grigore <larisa.grigore@oss.nxp.com>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>,
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Asutosh Das <quic_asutoshd@quicinc.com>, Can Guo <quic_cang@quicinc.com>,
 Pedro Sousa <pedrom.sousa@synopsys.com>,
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
 Ajay Neeli <ajay.neeli@amd.com>, Manivannan Sadhasivam <mani@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>, Peter Wang <peter.wang@mediatek.com>,
 Chaotian Jing <chaotian.jing@mediatek.com>,
 Stanley Jhu <chu.stanley@gmail.com>,
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
 Heiko Stuebner <heiko@sntech.de>, Orson Zhai <orsonzhai@gmail.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Chunyan Zhang <zhang.lyra@gmail.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
References: <20261222-b4-ufs-s32n7-v14-0-3de35659645a@oss.nxp.com>
 <20261222-b4-ufs-s32n7-v14-11-3de35659645a@oss.nxp.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261222-b4-ufs-s32n7-v14-11-3de35659645a@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2a05f65cb03a4kunm2e77598054b59
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSEMfVk0aGk4fTx4YGB4aGFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	tNT01VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=DAdeOpX+agHkwe6ge7QnRAasB7SAtsihHGMBnY6mxhEzSCGu9PDI5ylt9KxHbTCx+YP/uM7HJo4UTMg9z0Cky7oqUvlzLCnh/NoRUe1sLqu3hP67Pfrciaxnh4sZdfkTuebKmAL4IhHE4bRb413QOcdYK7wiXtjE+UF/u8fB8SI=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=Q7+U1wSN8EDEX6GNJPdde3IReJtcswL4GwGB87FncIY=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_164902_368693_C7E640B2 
X-CRM114-Status: GOOD (  18.50  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

在 2026/12/22 星期二 19:34, Larisa Grigore 写道:
> Add a flags argument to ufshcd_pltfrm_init() so that glue drivers can
> request optional behavior from the common platform code without
> affecting the other users of the helper.
> 
> No flags are defined yet, so all callers pass 0. No functional change.
> 
> Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
> ---
>   drivers/ufs/host/cdns-pltfrm.c        | 2 +-
>   drivers/ufs/host/tc-dwc-g210-pltfrm.c | 2 +-
>   drivers/ufs/host/ufs-amd-versal2.c    | 2 +-
>   drivers/ufs/host/ufs-exynos.c         | 2 +-
>   drivers/ufs/host/ufs-hisi.c           | 2 +-
>   drivers/ufs/host/ufs-mediatek.c       | 2 +-
>   drivers/ufs/host/ufs-qcom.c           | 2 +-
>   drivers/ufs/host/ufs-renesas.c        | 2 +-
>   drivers/ufs/host/ufs-rockchip.c       | 2 +-

Acked-by: Shawn Lin <shawn.lin@rock-chips.com> # rockchip

>   drivers/ufs/host/ufs-sprd.c           | 2 +-
>   drivers/ufs/host/ufshcd-pltfrm.c      | 4 +++-
>   drivers/ufs/host/ufshcd-pltfrm.h      | 3 ++-
>   12 files changed, 15 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/ufs/host/cdns-pltfrm.c b/drivers/ufs/host/cdns-pltfrm.c
> index 3ef62acb04fa..f6a19a5d7f14 100644
> --- a/drivers/ufs/host/cdns-pltfrm.c
> +++ b/drivers/ufs/host/cdns-pltfrm.c
> @@ -292,7 +292,7 @@ static int cdns_ufs_pltfrm_probe(struct platform_device *pdev)
>   	vops = (struct ufs_hba_variant_ops *)of_id->data;
>   
>   	/* Perform generic probe */
> -	err = ufshcd_pltfrm_init(pdev, vops);
> +	err = ufshcd_pltfrm_init(pdev, vops, 0);
>   	if (err)
>   		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
>   
> diff --git a/drivers/ufs/host/tc-dwc-g210-pltfrm.c b/drivers/ufs/host/tc-dwc-g210-pltfrm.c
> index 454ac88c357d..5ac1bc8ee7ce 100644
> --- a/drivers/ufs/host/tc-dwc-g210-pltfrm.c
> +++ b/drivers/ufs/host/tc-dwc-g210-pltfrm.c
> @@ -62,7 +62,7 @@ static int tc_dwc_g210_pltfm_probe(struct platform_device *pdev)
>   	vops = (struct ufs_hba_variant_ops *)of_id->data;
>   
>   	/* Perform generic probe */
> -	err = ufshcd_pltfrm_init(pdev, vops);
> +	err = ufshcd_pltfrm_init(pdev, vops, 0);
>   	if (err)
>   		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
>   
> diff --git a/drivers/ufs/host/ufs-amd-versal2.c b/drivers/ufs/host/ufs-amd-versal2.c
> index d9dc6716257d..03f5ded60d3e 100644
> --- a/drivers/ufs/host/ufs-amd-versal2.c
> +++ b/drivers/ufs/host/ufs-amd-versal2.c
> @@ -385,7 +385,7 @@ static int ufs_versal2_probe(struct platform_device *pdev)
>   	int ret;
>   
>   	/* Perform generic probe */
> -	ret = ufshcd_pltfrm_init(pdev, &ufs_versal2_hba_vops);
> +	ret = ufshcd_pltfrm_init(pdev, &ufs_versal2_hba_vops, 0);
>   	if (ret)
>   		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", ret);
>   
> diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
> index 265e01467a9b..c96ebf12c218 100644
> --- a/drivers/ufs/host/ufs-exynos.c
> +++ b/drivers/ufs/host/ufs-exynos.c
> @@ -2137,7 +2137,7 @@ static int exynos_ufs_probe(struct platform_device *pdev)
>   	if (drv_data && drv_data->vops)
>   		vops = drv_data->vops;
>   
> -	err = ufshcd_pltfrm_init(pdev, vops);
> +	err = ufshcd_pltfrm_init(pdev, vops, 0);
>   	if (err)
>   		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
>   
> diff --git a/drivers/ufs/host/ufs-hisi.c b/drivers/ufs/host/ufs-hisi.c
> index 5217e2e294f8..8537602a594a 100644
> --- a/drivers/ufs/host/ufs-hisi.c
> +++ b/drivers/ufs/host/ufs-hisi.c
> @@ -528,7 +528,7 @@ static int ufs_hisi_probe(struct platform_device *pdev)
>   
>   	of_id = of_match_node(ufs_hisi_of_match, pdev->dev.of_node);
>   
> -	return ufshcd_pltfrm_init(pdev, of_id->data);
> +	return ufshcd_pltfrm_init(pdev, of_id->data, 0);
>   }
>   
>   static void ufs_hisi_remove(struct platform_device *pdev)
> diff --git a/drivers/ufs/host/ufs-mediatek.c b/drivers/ufs/host/ufs-mediatek.c
> index 1a25fa0814d1..af3d61ae858d 100644
> --- a/drivers/ufs/host/ufs-mediatek.c
> +++ b/drivers/ufs/host/ufs-mediatek.c
> @@ -2457,7 +2457,7 @@ static int ufs_mtk_probe(struct platform_device *pdev)
>   
>   skip_phy:
>   	/* perform generic probe */
> -	err = ufshcd_pltfrm_init(pdev, &ufs_hba_mtk_vops);
> +	err = ufshcd_pltfrm_init(pdev, &ufs_hba_mtk_vops, 0);
>   	if (err) {
>   		dev_err(dev, "probe failed %d\n", err);
>   		goto out;
> diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
> index 059be29f32c6..9e7785cffb76 100644
> --- a/drivers/ufs/host/ufs-qcom.c
> +++ b/drivers/ufs/host/ufs-qcom.c
> @@ -2980,7 +2980,7 @@ static int ufs_qcom_probe(struct platform_device *pdev)
>   		vops = &ufs_hba_qcom_vops;
>   
>   	/* Perform generic probe */
> -	err = ufshcd_pltfrm_init(pdev, vops);
> +	err = ufshcd_pltfrm_init(pdev, vops, 0);
>   	if (err)
>   		return dev_err_probe(dev, err, "ufshcd_pltfrm_init() failed\n");
>   
> diff --git a/drivers/ufs/host/ufs-renesas.c b/drivers/ufs/host/ufs-renesas.c
> index e418c5878038..4267202185d8 100644
> --- a/drivers/ufs/host/ufs-renesas.c
> +++ b/drivers/ufs/host/ufs-renesas.c
> @@ -535,7 +535,7 @@ MODULE_DEVICE_TABLE(of, ufs_renesas_of_match);
>   
>   static int ufs_renesas_probe(struct platform_device *pdev)
>   {
> -	return ufshcd_pltfrm_init(pdev, &ufs_renesas_vops);
> +	return ufshcd_pltfrm_init(pdev, &ufs_renesas_vops, 0);
>   }
>   
>   static void ufs_renesas_remove(struct platform_device *pdev)
> diff --git a/drivers/ufs/host/ufs-rockchip.c b/drivers/ufs/host/ufs-rockchip.c
> index a97d1523f016..20336d9a8d1f 100644
> --- a/drivers/ufs/host/ufs-rockchip.c
> +++ b/drivers/ufs/host/ufs-rockchip.c
> @@ -254,7 +254,7 @@ static int ufs_rockchip_probe(struct platform_device *pdev)
>   	if (!vops)
>   		return dev_err_probe(dev, -ENODATA, "ufs_hba_variant_ops not defined.\n");
>   
> -	err = ufshcd_pltfrm_init(pdev, vops);
> +	err = ufshcd_pltfrm_init(pdev, vops, 0);
>   	if (err)
>   		return dev_err_probe(dev, err, "ufshcd_pltfrm_init failed\n");
>   
> diff --git a/drivers/ufs/host/ufs-sprd.c b/drivers/ufs/host/ufs-sprd.c
> index c812eb3e6b11..4ccba216fb03 100644
> --- a/drivers/ufs/host/ufs-sprd.c
> +++ b/drivers/ufs/host/ufs-sprd.c
> @@ -423,7 +423,7 @@ static int ufs_sprd_probe(struct platform_device *pdev)
>   	const struct of_device_id *of_id;
>   
>   	of_id = of_match_node(ufs_sprd_of_match, dev->of_node);
> -	err = ufshcd_pltfrm_init(pdev, of_id->data);
> +	err = ufshcd_pltfrm_init(pdev, of_id->data, 0);
>   	if (err)
>   		dev_err(dev, "ufshcd_pltfrm_init() failed %d\n", err);
>   
> diff --git a/drivers/ufs/host/ufshcd-pltfrm.c b/drivers/ufs/host/ufshcd-pltfrm.c
> index c238f6073ad0..f8b2d64b6b4b 100644
> --- a/drivers/ufs/host/ufshcd-pltfrm.c
> +++ b/drivers/ufs/host/ufshcd-pltfrm.c
> @@ -641,11 +641,13 @@ EXPORT_SYMBOL_GPL(ufshcd_init_host_params);
>    * ufshcd_pltfrm_init - probe routine of the driver
>    * @pdev: pointer to Platform device handle
>    * @vops: pointer to variant ops
> + * @flags: bitmask of UFSHCD_PLTFRM_* flags
>    *
>    * Return: 0 on success, non-zero value on failure.
>    */
>   int ufshcd_pltfrm_init(struct platform_device *pdev,
> -		       const struct ufs_hba_variant_ops *vops)
> +		       const struct ufs_hba_variant_ops *vops,
> +		       unsigned int flags)
>   {
>   	struct ufs_hba *hba;
>   	void __iomem *mmio_base;
> diff --git a/drivers/ufs/host/ufshcd-pltfrm.h b/drivers/ufs/host/ufshcd-pltfrm.h
> index 0a18a8aed94d..0dc48c8d89d5 100644
> --- a/drivers/ufs/host/ufshcd-pltfrm.h
> +++ b/drivers/ufs/host/ufshcd-pltfrm.h
> @@ -31,7 +31,8 @@ int ufshcd_negotiate_pwr_params(const struct ufs_host_params *host_params,
>   void ufshcd_init_host_params(struct ufs_host_params *host_params);
>   void ufshcd_parse_gear_limits(struct ufs_hba *hba, struct ufs_host_params *host_params);
>   int ufshcd_pltfrm_init(struct platform_device *pdev,
> -		       const struct ufs_hba_variant_ops *vops);
> +		       const struct ufs_hba_variant_ops *vops,
> +		       unsigned int flags);
>   void ufshcd_pltfrm_remove(struct platform_device *pdev);
>   int ufshcd_populate_vreg(struct device *dev, const char *name,
>   			 struct ufs_vreg **out_vreg, bool skip_current);
> 


