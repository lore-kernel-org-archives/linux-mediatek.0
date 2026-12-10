Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0B2606A32D
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 07:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x7cPe/e4;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AoO1spwd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cSc3o1++Ry44+Wq908ndKNDeRDDCEqP10ebN0NgCDTw=; b=x7cPe/e4BfQzKpSBhv2R6yeaKn
	aR16zsEYwRRtlpuWcE+/X9/2UC2W0+d1VvVS2vDxGvhkyOPIXBWvhRgPvdCOgNsTi5B0kvc3/WXyT
	3DpoAOkAGoBR4xgIpA0/PLFZbXqqsPiJY/iVEO4va2NrFSkoJ/EiHfgrqnfyhjl9zpqO2KVyzaFr1
	ll53DA3mmCGo+FmNnHi2EwtxbjUbOc218T6rB99ZG9Ai+fpwF4s1WHPpE0DCVPNX9/wW5XJzWAo3X
	wpG6GR3kGlR9knLjagKc/MzEJvNXOsrOcEJE3syse5B4cq+zrSUONSAP7iVKRx3pxdZ+wi8VhAdPD
	1+lS/n+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYaL-0000000E2TJ-0LYe;
	Thu, 10 Dec 2026 07:29:01 +0000
Received: from mgamail.intel.com ([192.198.163.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYaH-0000000E2SZ-37AI;
	Thu, 10 Dec 2026 07:28:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796887738; x=1828423738;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=cSc3o1++Ry44+Wq908ndKNDeRDDCEqP10ebN0NgCDTw=;
  b=AoO1spwdBcxLFca4fQtvcqi8fuLImyRFzF92SF4qRMNwNYpHeXaw7kSU
   8Z55U+7ALu6xCkVYtbgvl6gT9QuyvPw5CZ/Eoy7PjiMQLSLZTRpYTxEkh
   CDJNHNIB+/zmiNVuPji90CU6UH8yr9jKv94serLgBANRZaUqYr5s+LTtb
   5m3lyY0dHr70QtCuq2JUCGf3VznvDOpJJImpi61fCk5d/LFM+zyoPIILF
   Pu5QmaqO+d7EEmV/pS6t17vPCkv+vyNb6fd5RKt8dQSNzzX0P4sSC0M23
   KPRCkMzezJtPl5D9RUzNJR+DvNNvMkLwacY44e3MXKbeeiNQYYOeppVMz
   g==;
X-CSE-ConnectionGUID: dDDNrFUnRruSBJR4fQh/xg==
X-CSE-MsgGUID: p3k0f5QDTa+u9jWR4T09vw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5770552"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5770552"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 23:28:55 -0800
X-CSE-ConnectionGUID: 6dL+ZjfhQKShTV6km+qb8g==
X-CSE-MsgGUID: 5Y/g6ktmTC+jkh32HJSxnA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15304949"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa008.jf.intel.com with ESMTP; 09 Dec 2026 23:28:51 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id BF71F99; Thu, 10 Dec 2026 08:28:49 +0100 (CET)
Date: Thu, 10 Dec 2026 08:28:49 +0100
From: "mika.westerberg@linux.intel.com" <mika.westerberg@linux.intel.com>
To: Chunfeng Yun =?utf-8?B?KOS6keaYpeWzsCk=?= <Chunfeng.Yun@mediatek.com>
Cc: "konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"westeri@kernel.org" <westeri@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	"YehezkelShB@gmail.com" <YehezkelShB@gmail.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"sven@kernel.org" <sven@kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"andreas.noever@gmail.com" <andreas.noever@gmail.com>,
	"matthias.bgg@gmail.com" <matthias.bgg@gmail.com>,
	"linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v4 04/14] thunderbolt: Encapsulate router device type
 checks in switch.c
Message-ID: <20261210072849.GO210128@black.igk.intel.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-5-chunfeng.yun@mediatek.com>
 <20261209060341.GA210128@black.igk.intel.com>
 <bd64cbecfe17d1db8440445426681edc36fd9310.camel@mediatek.com>
 <20261209083054.GJ210128@black.igk.intel.com>
 <bc1ab802ab6ef1d9a6f394cc1f7c189d21dbcd3e.camel@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bc1ab802ab6ef1d9a6f394cc1f7c189d21dbcd3e.camel@mediatek.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_232857_805719_971E0124 
X-CRM114-Status: GOOD (  20.27  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 07:21:31AM +0000, Chunfeng Yun (云春峰) wrote:
> On 三, 2026-12-09 at 09:30 +0100, mika.westerberg@linux.intel.com wrote:
> > On Wed, Dec 09, 2026 at 08:11:52AM +0000, Chunfeng Yun (云春峰) wrote:
> > > Hi,
> > > 
> > > On 三, 2026-12-09 at 07:03 +0100, Mika Westerberg wrote:
> > > > > 
> > > > > 
> > > > > --- a/drivers/thunderbolt/switch.c
> > > > > +++ b/drivers/thunderbolt/switch.c
> > > > > @@ -2397,6 +2397,20 @@ const struct device_type tb_switch_type
> > > > > = {
> > > > >  	.pm = &tb_switch_pm_ops,
> > > > >  };
> > > > >  
> > > > > +/**
> > > > > + * tb_to_switch() - Return a router pointer from a device
> > > > > + * @dev: Device to check
> > > > > + *
> > > > > + * Return: Pointer to &struct tb_switch if @dev is a router,
> > > > > %NULL
> > > > > otherwise.
> > > > > + */
> > > > > +struct tb_switch *tb_to_switch(const struct device *dev)
> > > > 
> > > > This should be without const because we return non-const pointer.
> > > 
> > > There is build warning when remove const:
> > > 
> > > switch.c: In function 'tb_switch_uevent':
> > > switch.c:2331:45: warning: passing argument 1 of 'tb_to_switch'
> > > discards 'const' qualifier from pointer target type [-Wdiscarded-
> > > qualifiers]
> > >  2331 |         struct tb_switch *sw = tb_to_switch(dev);
> > >       |                                             ^~~
> > > 
> > > will leave it unchanged.
> > 
> > Or I would prefer to do the change and then in this single place use
> > container_of_const()?
> Seems itself also causes build warning:
> 
> drivers/thunderbolt/switch.c: In function 'tb_to_switch':
> include/linux/container_of.h:36:42: warning: return discards 'const'
> qualifier from pointer target type [-Wdiscarded-qualifiers]
>    36 |                 const typeof(*(ptr)) *: ((const type
> *)container_of(ptr, type, member)),\
>       |                                        
> ~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> drivers/thunderbolt/switch.c:2416:24: note: in expansion of macro
> 'container_of_const'
>  2416 |                 return container_of_const(dev, struct
> tb_switch, dev);
>       |                        ^~~~~~~~~~~~~~~~~~

I mean do the container_of_const() in tb_switch_uevent(), don't call
tb_to_switch_there() then make tb_to_switch() take non-const pointer. Make
sense?

