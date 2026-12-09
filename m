Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E937C606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 06:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a0lvz6Gx;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OMKaFtwD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oXH1eVS4rYTZmJ7BmVLMCezNjQeN8AeXrHmCun0Fjfo=; b=a0lvz6Gxln4Iycm5CdyY1Tgp4f
	AeOj8fL5VR2KDhFOl9unztfF+ztJ0+FSOWchZ7jhABd0tMx+J9yEez4GHfcVQNcjrx0Kth4AS8Dz4
	aJaoUQ2V4GBmidklfpoTgzgx0CRNqOryPyzJi6M5qz2pNkcri3dPGiVwfIqpQydNyGmZyYwePy1l2
	i1Jm6yQ+D+1rAT1Z+RWQrkNJNR5ZknPl5O3a81SbVwo9YjyUKuzoBhuYDmzd3f6gEYgYnrk0xIehW
	QA5Yt9MyhMtPDdW5/PrcRlmDQ62FrvCsuqEPWlOchNVgvTeSXFa6w6kzFYJYnDzA/H4DEnPp5TE2X
	Ai7Gem5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbB40-0000000AxHz-2qeZ;
	Wed, 09 Dec 2026 06:22:04 +0000
Received: from mgamail.intel.com ([192.198.163.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbB3t-0000000AxHM-3mXS;
	Wed, 09 Dec 2026 06:22:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796797317; x=1828333317;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=oXH1eVS4rYTZmJ7BmVLMCezNjQeN8AeXrHmCun0Fjfo=;
  b=OMKaFtwDD1AJXrro1y3GVLQjDQ5bBlwbsTBHGDIdOnHKHaz/T3IjM13E
   LrvYzn1Dz6v/knW+4mZTPEAHYLD4q++sT3A1um9Lop5KXh3RL8m+6/Qlt
   cbI5KU55UfAeE30L0MR1+ce4JI9s8mKjViLBdP5Xf6N0wAETo6+gjh7Vt
   LbJWQVKCNVVabmrRQxC950lTTztMgtT+dThT1wCWFyTazy5qL3g1PTRkh
   8EAWjXtvQ8Vdcf4434bXKZqadkLEW9NTQV5XSZH0bWtq/+FT4Jw2zAda4
   rKGu1LImmNEIPd5OZAe99645VBkzTq1r51O6Yl81sIkivipL0oXbO2Rr4
   Q==;
X-CSE-ConnectionGUID: mdkPqEoLQiOda7tWjI02jA==
X-CSE-MsgGUID: fqdMzf9PSwuXBUPknmdO4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5758473"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5758473"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:21:57 -0800
X-CSE-ConnectionGUID: aVlw1Ym5TgWxTCO+moiblA==
X-CSE-MsgGUID: I3DLhxXAQ1mBNLNrgjCjiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15285003"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa003.fm.intel.com with ESMTP; 08 Dec 2026 22:21:55 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id F0BD599; Wed, 09 Dec 2026 07:21:53 +0100 (CET)
Date: Wed, 9 Dec 2026 07:21:53 +0100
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
Subject: Re: [PATCH v4 14/14] thunderbolt: Drop WARN_ON() in
 tb_disconnect_pci()
Message-ID: <20261209062153.GE210128@black.igk.intel.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-15-chunfeng.yun@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261205083342.4009278-15-chunfeng.yun@mediatek.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_222159_611231_337D4D7A 
X-CRM114-Status: GOOD (  23.66  )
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

On Sat, Dec 05, 2026 at 04:33:39PM +0800, Chunfeng Yun wrote:
> tb_disconnect_pci() uses WARN_ON() if the upstream PCIe adapter port
> or the associated PCIe tunnel cannot be found. This triggers a full
> kernel stack trace in dmesg.
> 
> However, tb_disconnect_pci() is invoked when userspace deauthorizes
> a router via sysfs (writing 0 to 'authorized'). Under dynamic runtime
> conditions, an upstream port or active tunnel may not exist.
> For example:
> - If a USB4 router fails to resume or is unplugged during system/link
>   sleep, the disconnect flow may tear down and free the PCIe tunnel
>   before userspace deauthorization runs.
> - If PCIe tunnel activation previously failed (e.g., due to link
>   training or Type-C handshake hiccups), the tunnel was never
>   established in the first place.
> 
> it seems unnecessary due to it does not indicate a kernel bug.
> Furthermore, it causes unnecessary kernel panics on systems
> booted with panic_on_warn.
> 
> Since -ENODEV is already returned to notify callers, simply drop the
> WARN_ON() checks while keeping the -ENODEV return.
> 
> Fixes: 3da88be24997 ("thunderbolt: Add support for de-authorizing devices")
> 

I saw this in some other patch but Fixes: should not be separated with an
empty line. So:

Fixes: 3da88be24997 ("thunderbolt: Add support for de-authorizing devices")
Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>

> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---
> v4: Add Fixes in commit message
> 
> v3:
> * Modify commit message.
> * Reworked sw->is_unplugged checks to directly drop the WARN_ON(!up)
>   and WARN_ON(!tunnel) checks in tb_disconnect_pci()
> 
> v2: no changes
> ---
>  drivers/thunderbolt/tb.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
> index 57c11ba13459..5f674c305d43 100644
> --- a/drivers/thunderbolt/tb.c
> +++ b/drivers/thunderbolt/tb.c
> @@ -2267,11 +2267,11 @@ static int tb_disconnect_pci(struct tb *tb, struct tb_switch *sw)
>  	struct tb_port *up;
>  
>  	up = tb_switch_find_port(sw, TB_TYPE_PCIE_UP);
> -	if (WARN_ON(!up))
> +	if (!up)
>  		return -ENODEV;
>  
>  	tunnel = tb_find_tunnel(tb, TB_TUNNEL_PCI, NULL, up);
> -	if (WARN_ON(!tunnel))
> +	if (!tunnel)
>  		return -ENODEV;
>  
>  	tb_switch_xhci_disconnect(sw);
> -- 
> 2.45.2

