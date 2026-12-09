Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA3E606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 06:03:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=od4zRnvc;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fDwdfXdr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cY/evqMf9U7gDOXtmfx49m9A8OCS3bxISqbnScarhaQ=; b=od4zRnvcW13Vv9uys+4AVUJnny
	vBhWZ91htKQkSUyAAFVPzXQKrq711RO0HZ3H/dw0DSBVWhiZA3qeCpk+P0rwWa77uvjF2rK/r5HhN
	a7irJ3J7ovS+6YywLaYKamt6UdD7SGNDr1Mg4tVGq9UHA1HYIJ2p2FfUCv5atXCMCpemHUMKAUgXa
	npHYF4MrTMBziS1Rq1zngA0c2XRwiAZKGl113V0HuoebpnlDkndyBzTxnqla7Bj3HdGTvCeeKnGWM
	LbObM4D8d6gMOO+oxsRvicCvYju0HCHNy5k89zDeRUA73p8+qOrFtjjXhjcg63xsp8DyG/fAL0tjE
	byCCffNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAmK-0000000AvE7-3SOn;
	Wed, 09 Dec 2026 06:03:48 +0000
Received: from mgamail.intel.com ([198.175.65.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAmI-0000000AvDf-1KwP;
	Wed, 09 Dec 2026 06:03:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796796227; x=1828332227;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=cY/evqMf9U7gDOXtmfx49m9A8OCS3bxISqbnScarhaQ=;
  b=fDwdfXdr7gZRoMA3GSshMGXdxZ/RBu/V6ssRpEAEQwh/WCQgW4CYD8R2
   OU83ObDluV5kmykjmLIdzVq2mWNvwUdVpgG5dYyEZyDKys2Bq4qzwFAtC
   jK5cAPdIrlCP9Rvz2yhLaedLK+wVEK5T63TkDoeP0H1hM5x0cYg9jddSF
   Db5/ZeifKhRxGpserSK0Yk2ithhb9UT0iXv6/5GeX2BcFN6lYbuTqJBvU
   Zpf64VsOPAIqZe8r9asCOw4TtKivVJrMF/BI2Ma7YNFbCABNBEVbxpV7f
   ZgMLtt/7PJ0DVTmZm8duiFDhyu9Z+M/fE67pygMH2pDownCZ2cpiwjcSv
   A==;
X-CSE-ConnectionGUID: MelUcU6qTSaTazrBW496hA==
X-CSE-MsgGUID: MtqF+PSeR4yuQejSENOQpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5663249"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5663249"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:03:46 -0800
X-CSE-ConnectionGUID: WAAMz7LnRBG/g7U1yXxiYQ==
X-CSE-MsgGUID: 4lFLkoxLQrqwcnDt1f53aA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15781631"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa010.fm.intel.com with ESMTP; 08 Dec 2026 22:03:42 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 476B599; Wed, 09 Dec 2026 07:03:41 +0100 (CET)
Date: Wed, 9 Dec 2026 07:03:41 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Chunfeng Yun <chunfeng.yun@mediatek.com>
Cc: Mika Westerberg <westeri@kernel.org>,
	Andreas Noever <andreas.noever@gmail.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sven Peter <sven@kernel.org>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH v4 04/14] thunderbolt: Encapsulate router device type
 checks in switch.c
Message-ID: <20261209060341.GA210128@black.igk.intel.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-5-chunfeng.yun@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261205083342.4009278-5-chunfeng.yun@mediatek.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_220346_428657_E7949048 
X-CRM114-Status: GOOD (  28.60  )
X-Spam-Score: -5.0 (-----)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sat, Dec 05, 2026 at 04:33:29PM +0800, Chunfeng Yun wrote:
> Currently, tb_is_switch() and tb_to_switch() are inline functions in
> tb.h that directly inspect dev->type == &tb_switch_type. In addition,
> pci.c has an open-coded child router lookup in
> icl_nhi_is_device_connected() that calls tb_is_switch().
> 
> This directly exposes the internal struct device_type tb_switch_type to
> outside files. In preparation for modularizing PCIe NHI and ICM support
> into a separate module, this would require exporting the internal
> tb_switch_type structure to avoid modpost undefined symbol errors.
> 
> Encapsulate router type inspection entirely within switch.c:
> - Move tb_to_switch() out-of-line into switch.c.
> - Move the child router check from pci.c to switch.c as
>   tb_switch_has_children().
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>

This is great stuff. Few minor comments below.

> ---
> new patch
> ---
>  drivers/thunderbolt/pci.c    | 17 +----------------
>  drivers/thunderbolt/switch.c | 33 +++++++++++++++++++++++++++++++++
>  drivers/thunderbolt/tb.h     |  9 ++-------
>  3 files changed, 36 insertions(+), 23 deletions(-)
> 
> diff --git a/drivers/thunderbolt/pci.c b/drivers/thunderbolt/pci.c
> index 11543bcb5634..c1f9ed93c364 100644
> --- a/drivers/thunderbolt/pci.c
> +++ b/drivers/thunderbolt/pci.c
> @@ -324,21 +324,6 @@ static const struct tb_nhi_ops pci_nhi_default_ops = {
>  
>  #define ICL_LC_MAILBOX_TIMEOUT	500 /* ms */
>  
> -static int check_for_device(struct device *dev, void *data)
> -{
> -	return tb_is_switch(dev);
> -}
> -
> -static bool icl_nhi_is_device_connected(struct tb_nhi *nhi)
> -{
> -	struct tb *tb = dev_get_drvdata(nhi->dev);
> -	int ret;
> -
> -	ret = device_for_each_child(&tb->root_switch->dev, NULL,
> -				    check_for_device);
> -	return ret > 0;
> -}
> -
>  static int icl_nhi_force_power(struct tb_nhi *nhi, bool power)
>  {
>  	struct pci_dev *pdev = to_pci_dev(nhi->dev);
> @@ -435,7 +420,7 @@ static int icl_nhi_suspend(struct tb_nhi *nhi)
>  	struct tb *tb = dev_get_drvdata(nhi->dev);
>  	int ret;
>  
> -	if (icl_nhi_is_device_connected(nhi))
> +	if (tb_switch_has_children(tb->root_switch))
>  		return 0;
>  
>  	if (tb_switch_is_icm(tb->root_switch)) {
> diff --git a/drivers/thunderbolt/switch.c b/drivers/thunderbolt/switch.c
> index d22d8db8f890..0388c20c574a 100644
> --- a/drivers/thunderbolt/switch.c
> +++ b/drivers/thunderbolt/switch.c
> @@ -2397,6 +2397,20 @@ const struct device_type tb_switch_type = {
>  	.pm = &tb_switch_pm_ops,
>  };
>  
> +/**
> + * tb_to_switch() - Return a router pointer from a device
> + * @dev: Device to check
> + *
> + * Return: Pointer to &struct tb_switch if @dev is a router, %NULL otherwise.
> + */
> +struct tb_switch *tb_to_switch(const struct device *dev)

This should be without const because we return non-const pointer.

> +{
> +	if (tb_is_switch(dev))
> +		return container_of(dev, struct tb_switch, dev);
> +

Drop the empty line as it was originally.

> +	return NULL;
> +}
> +
>  static int tb_switch_get_generation(struct tb_switch *sw)
>  {
>  	if (tb_switch_is_usb4(sw))
> @@ -3904,6 +3918,25 @@ struct tb_port *tb_switch_find_port(struct tb_switch *sw,
>  	return NULL;
>  }
>  
> +static int check_for_device(struct device *dev, void *data)
> +{
> +	return tb_is_switch(dev);

Should we also count for XDomains, does that matter?

> +}
> +
> +/**
> + * tb_switch_has_children() - Check if router has any child routers connected
> + * @sw: Router to check
> + *
> + * Return: %true if there is at least one child router connected to @sw.
> + */
> +bool tb_switch_has_children(struct tb_switch *sw)
> +{
> +	int ret;
> +
> +	ret = device_for_each_child(&sw->dev, NULL, check_for_device);
> +	return ret > 0;

You can get rid of ret:

	return device_for_each_child(&sw->dev, NULL, check_for_device) > 0;

> +}
> +
>  /*
>   * Can be used for read/write a specified PCIe bridge for any Thunderbolt 3
>   * device. For now used only for Titan Ridge.
> diff --git a/drivers/thunderbolt/tb.h b/drivers/thunderbolt/tb.h
> index e86845762e22..9158b8f3580f 100644
> --- a/drivers/thunderbolt/tb.h
> +++ b/drivers/thunderbolt/tb.h
> @@ -862,10 +862,12 @@ int tb_switch_wait_for_bit(struct tb_switch *sw, u32 offset, u32 bit,
>  void tb_sw_set_unplugged(struct tb_switch *sw);
>  struct tb_port *tb_switch_find_port(struct tb_switch *sw,
>  				    enum tb_port_type type);
> +bool tb_switch_has_children(struct tb_switch *sw);
>  struct tb_switch *tb_switch_find_by_link_depth(struct tb *tb, u8 link,
>  					       u8 depth);
>  struct tb_switch *tb_switch_find_by_uuid(struct tb *tb, const uuid_t *uuid);
>  struct tb_switch *tb_switch_find_by_route(struct tb *tb, u64 route);
> +struct tb_switch *tb_to_switch(const struct device *dev);
>  
>  /**
>   * tb_switch_for_each_port() - Iterate over each switch port
> @@ -895,13 +897,6 @@ static inline bool tb_is_switch(const struct device *dev)
>  	return dev->type == &tb_switch_type;
>  }
>  
> -static inline struct tb_switch *tb_to_switch(const struct device *dev)
> -{
> -	if (tb_is_switch(dev))
> -		return container_of(dev, struct tb_switch, dev);
> -	return NULL;
> -}
> -
>  static inline struct tb_switch *tb_switch_parent(struct tb_switch *sw)
>  {
>  	return tb_to_switch(sw->dev.parent);
> -- 
> 2.45.2

