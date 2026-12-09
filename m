Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51C7606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 06:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r1fcVblT;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ApzlGKPw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tRKfC6VOg8iwN8uclZXX/KDoOG4zFGHVbSiMzQtY+wA=; b=r1fcVblTCVb35gJxR7S2wzDsFz
	RoGkEOX/eG6isYurwI3/tWGWg/XIRnRuSF4c4W164HqsfKg+wLF2sasE4cW5tQvms3iIo0v9Al2Y5
	ROgkBkTr7heha/iZhY+UjqbF/OjQHWKjm2exFfQyALoKZUZCDsCOubGvrv647yVrZlrUGlDiUNIo9
	jWmiwd1kzS5NWEFGEcG+oQ8csFzaVhg333AgkVZBc4AhsOODJk7JGib5tTKT0wixBFTqIw7vl1U/q
	ybb6O/Mha4a0W+PUNKOwGLcTrYTNYUAKsrYoHEHik0Sv5M2atTSwkKR0lhHgW0EPNQp6fIiN0QXK9
	M0mF1YJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAqI-0000000AvTe-2khy;
	Wed, 09 Dec 2026 06:07:54 +0000
Received: from mgamail.intel.com ([198.175.65.21])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAq8-0000000AvRw-48CR;
	Wed, 09 Dec 2026 06:07:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796796465; x=1828332465;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=tRKfC6VOg8iwN8uclZXX/KDoOG4zFGHVbSiMzQtY+wA=;
  b=ApzlGKPwzHVAwZJClVBA8XToyxAFfzc2VsxAy6r2HodNbDmyLQM5vBb5
   af9Y6kd7PexWYaaYNckkdSUu25NuWjkCF5zY4kSNpkeCZPwLCROoRYgjg
   IwmBPv3w7vFaVOj/WV10yFLv8te/DSB/PHRUXObHYqFq6ZPhUMC2nYVQX
   11Qko5iK9yoJer9N+/xawSyjmlasM3lTnEaxS32s2HYdxeP9xZfmway2W
   sNP+6QxS8+kzk90nOfKHV4239zeEVoV4Z9xUNJ+99RgKZQonwcm1oAopC
   nKsmGInIE9DljFC1/SPFk5ZMErozTCJCkJl18K955nH+d8iE7AmLCl2Qo
   Q==;
X-CSE-ConnectionGUID: c7eWZoptRuWBuJoGq3SSiA==
X-CSE-MsgGUID: VDQdwC6oRDWw7jHkHeoe2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5863221"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5863221"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:07:44 -0800
X-CSE-ConnectionGUID: 6j+VUqE1QbCjka423lpmiw==
X-CSE-MsgGUID: kgBHyd2vTUSU0DjrfGV+/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6681708"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa010.jf.intel.com with ESMTP; 08 Dec 2026 22:07:41 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 2A34D99; Wed, 09 Dec 2026 07:07:40 +0100 (CET)
Date: Wed, 9 Dec 2026 07:07:40 +0100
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
Subject: Re: [PATCH v4 05/14] thunderbolt: Move rpm_complete bus walk to
 domain.c
Message-ID: <20261209060740.GB210128@black.igk.intel.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-6-chunfeng.yun@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261205083342.4009278-6-chunfeng.yun@mediatek.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_220751_531846_2A74A27F 
X-CRM114-Status: GOOD (  24.48  )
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

On Sat, Dec 05, 2026 at 04:33:30PM +0800, Chunfeng Yun wrote:
> Currently, remove_unplugged_switch() in icm.c traverses all devices on
> the bus using bus_for_each_dev(&tb_bus_type, ...) to signal rpm_complete
> before calling tb_switch_remove().
> 
> This creates a direct dependency on the internal struct bus_type
> tb_bus_type in icm.c. When icm.c is modularized, this would require
> exporting tb_bus_type to other modules, leaking subsystem core internals.
> 
> Encapsulate this bus traversal inside domain.c as tb_domain_complete_rpm().
> This keeps tb_bus_type private to domain.c and eliminates the need to
> export the bus structure.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---
> new patch
> ---
>  drivers/thunderbolt/domain.c | 24 ++++++++++++++++++++++++
>  drivers/thunderbolt/icm.c    | 17 +----------------
>  drivers/thunderbolt/tb.h     |  1 +
>  3 files changed, 26 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/thunderbolt/domain.c b/drivers/thunderbolt/domain.c
> index 24611f05b3cd..075e0f8af1e8 100644
> --- a/drivers/thunderbolt/domain.c
> +++ b/drivers/thunderbolt/domain.c
> @@ -881,6 +881,30 @@ int tb_domain_unregister_unplugged_xdomains(struct tb *tb)
>  	return ctx.n;
>  }
>  
> +static int complete_rpm(struct device *dev, void *data)
> +{
> +	struct tb_switch *sw = tb_to_switch(dev);
> +
> +	if (sw && sw->tb == data)
> +		complete(&sw->rpm_complete);
> +
> +	return 0;
> +}
> +
> +/**
> + * tb_domain_complete_rpm() - Signal runtime resume completion for router and below

Since it is now exported we should name it better. Perhaps
tb_domain_pm_runtime_complete_switch() (or if you can figure shorter name
that's even better). Something that follows the naming for PM core as well.

> + * @tb: Domain the router belongs to
> + * @sw: Router to complete runtime resume
> + *
> + * Signal @sw and routers below for rpm_complete because
> + * tb_switch_remove() calls pm_runtime_get_sync() that then waits for it.
> + */
> +void tb_domain_complete_rpm(struct tb *tb, struct tb_switch *sw)
> +{
> +	complete_rpm(&sw->dev, tb);
> +	bus_for_each_dev(&tb_bus_type, &sw->dev, tb, complete_rpm);
> +}
> +
>  int tb_domain_init(void)
>  {
>  	int ret;
> diff --git a/drivers/thunderbolt/icm.c b/drivers/thunderbolt/icm.c
> index a295a5e6cc9c..f2c387d226f0 100644
> --- a/drivers/thunderbolt/icm.c
> +++ b/drivers/thunderbolt/icm.c
> @@ -2068,28 +2068,13 @@ static void icm_unplug_children(struct tb_switch *sw)
>  	}
>  }
>  
> -static int complete_rpm(struct device *dev, void *data)
> -{
> -	struct tb_switch *sw = tb_to_switch(dev);
> -
> -	if (sw && sw->tb == data)
> -		complete(&sw->rpm_complete);
> -	return 0;
> -}
> -
>  static void remove_unplugged_switch(struct tb_switch *sw)
>  {
>  	struct device *parent = get_device(sw->dev.parent);
>  
>  	pm_runtime_get_sync(parent);
>  
> -	/*
> -	 * Signal this and switches below for rpm_complete because
> -	 * tb_switch_remove() calls pm_runtime_get_sync() that then waits
> -	 * for it.
> -	 */
> -	complete_rpm(&sw->dev, sw->tb);
> -	bus_for_each_dev(&tb_bus_type, &sw->dev, sw->tb, complete_rpm);
> +	tb_domain_complete_rpm(sw->tb, sw);
>  	tb_switch_remove(sw);
>  
>  	pm_runtime_mark_last_busy(parent);
> diff --git a/drivers/thunderbolt/tb.h b/drivers/thunderbolt/tb.h
> index 9158b8f3580f..d6c188922ca1 100644
> --- a/drivers/thunderbolt/tb.h
> +++ b/drivers/thunderbolt/tb.h
> @@ -797,6 +797,7 @@ int tb_domain_disconnect_xdomain_paths(struct tb *tb, struct tb_xdomain *xd,
>  				       int receive_path, int receive_ring);
>  int tb_domain_disconnect_all_paths(struct tb *tb);
>  int tb_domain_unregister_unplugged_xdomains(struct tb *tb);
> +void tb_domain_complete_rpm(struct tb *tb, struct tb_switch *sw);
>  
>  static inline struct tb *tb_domain_get(struct tb *tb)
>  {
> -- 
> 2.45.2

