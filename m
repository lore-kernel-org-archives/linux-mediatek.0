Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD22D606A325
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 07:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xJqOZxPU;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ENsI35yB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7dqM0zQCpSFN0ZmwgGZip/StXoQ8SSuyYDXTcX5NBuI=; b=xJqOZxPUiXppbrxRGcUtvViIc/
	pGSKA1AIAI5gOTQvyZO9ddmCgQPS02yk0gfUQjP/FTkE3tEsBZLPHGFeFiMkh5INFD0zfatXiow7D
	Gy3MHRgz1Er0O8omE02JKl64Kf+o9/IobMx6Pwi//pTAVsDiEIN6O0p3sPWfkGf4CbCT4vzi4dN8u
	bgLxuqyPrkSgQgj6q/jD5o3pgqUEOOH9FCu4TWsgoDYYIBjVZM2Zn1CquKCkAAWH9PpKflMo8Q01Y
	RCWvapB4u9E9HOLlygSwm+7rfm8gACaWYHo8mIgBq14qAkBCKE0PMseDVe3n021klz3CF0+TXP7j6
	8IWRLe2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYdH-0000000E2uF-2AMj;
	Thu, 10 Dec 2026 07:32:03 +0000
Received: from mgamail.intel.com ([198.175.65.19])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYdD-0000000E2tQ-0F9k;
	Thu, 10 Dec 2026 07:32:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796887920; x=1828423920;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=7dqM0zQCpSFN0ZmwgGZip/StXoQ8SSuyYDXTcX5NBuI=;
  b=ENsI35yBoIvv0foL+KfyB6WMlcY6DyniUuwBMpSxesaB0ocdAlEWtidW
   vlTSZ60ZvJpx//hGDQqT3kcsPmZH/tpAmtzBnA7DRAypG1sVJ+E6itk3p
   BIkvbOfdBcSpip227E6p3votMWD7eQqDRyTy3KeRBQ+MHLYFwxVfzO7K5
   +3tY4RJObZ2Bc8PLYOrv32FkbBTLtgOw5VA9MxImHZDxAoOXaa7f7iEPK
   GCMwxCyg5ZgOln2k94Wq8agjWIVZA3VXEnxftaALNpvbXD6x59bPiBKzF
   U1/qAv4if3XLXIw75kbC8S54mLLtQxypBf/SvFQ4YlTvF86gwn+2p0+Iv
   Q==;
X-CSE-ConnectionGUID: oi8+SgZNRu6djedrUT9RqA==
X-CSE-MsgGUID: s2bX0Q9aRZeaX9P9J70hMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5953180"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5953180"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 23:31:58 -0800
X-CSE-ConnectionGUID: nPM6CRb+Spqq1Z0kW6x0Cw==
X-CSE-MsgGUID: q7qIJzmZSKCfzJvu4ogUIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15331923"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa005.jf.intel.com with ESMTP; 09 Dec 2026 23:31:55 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 01F3A99; Thu, 10 Dec 2026 08:31:53 +0100 (CET)
Date: Thu, 10 Dec 2026 08:31:53 +0100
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
Message-ID: <20261210073153.GP210128@black.igk.intel.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-5-chunfeng.yun@mediatek.com>
 <20261209060341.GA210128@black.igk.intel.com>
 <bd64cbecfe17d1db8440445426681edc36fd9310.camel@mediatek.com>
 <20261209083054.GJ210128@black.igk.intel.com>
 <bc1ab802ab6ef1d9a6f394cc1f7c189d21dbcd3e.camel@mediatek.com>
 <20261210072849.GO210128@black.igk.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261210072849.GO210128@black.igk.intel.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_233159_137207_B215D281 
X-CRM114-Status: GOOD (  20.98  )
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

On Thu, Dec 10, 2026 at 08:28:49AM +0100, mika.westerberg@linux.intel.com wrote:
> On Thu, Dec 10, 2026 at 07:21:31AM +0000, Chunfeng Yun (云春峰) wrote:
> > On 三, 2026-12-09 at 09:30 +0100, mika.westerberg@linux.intel.com wrote:
> > > On Wed, Dec 09, 2026 at 08:11:52AM +0000, Chunfeng Yun (云春峰) wrote:
> > > > Hi,
> > > > 
> > > > On 三, 2026-12-09 at 07:03 +0100, Mika Westerberg wrote:
> > > > > > 
> > > > > > 
> > > > > > --- a/drivers/thunderbolt/switch.c
> > > > > > +++ b/drivers/thunderbolt/switch.c
> > > > > > @@ -2397,6 +2397,20 @@ const struct device_type tb_switch_type
> > > > > > = {
> > > > > >  	.pm = &tb_switch_pm_ops,
> > > > > >  };
> > > > > >  
> > > > > > +/**
> > > > > > + * tb_to_switch() - Return a router pointer from a device
> > > > > > + * @dev: Device to check
> > > > > > + *
> > > > > > + * Return: Pointer to &struct tb_switch if @dev is a router,
> > > > > > %NULL
> > > > > > otherwise.
> > > > > > + */
> > > > > > +struct tb_switch *tb_to_switch(const struct device *dev)
> > > > > 
> > > > > This should be without const because we return non-const pointer.
> > > > 
> > > > There is build warning when remove const:
> > > > 
> > > > switch.c: In function 'tb_switch_uevent':
> > > > switch.c:2331:45: warning: passing argument 1 of 'tb_to_switch'
> > > > discards 'const' qualifier from pointer target type [-Wdiscarded-
> > > > qualifiers]
> > > >  2331 |         struct tb_switch *sw = tb_to_switch(dev);
> > > >       |                                             ^~~
> > > > 
> > > > will leave it unchanged.
> > > 
> > > Or I would prefer to do the change and then in this single place use
> > > container_of_const()?
> > Seems itself also causes build warning:
> > 
> > drivers/thunderbolt/switch.c: In function 'tb_to_switch':
> > include/linux/container_of.h:36:42: warning: return discards 'const'
> > qualifier from pointer target type [-Wdiscarded-qualifiers]
> >    36 |                 const typeof(*(ptr)) *: ((const type
> > *)container_of(ptr, type, member)),\
> >       |                                        
> > ~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> > drivers/thunderbolt/switch.c:2416:24: note: in expansion of macro
> > 'container_of_const'
> >  2416 |                 return container_of_const(dev, struct
> > tb_switch, dev);
> >       |                        ^~~~~~~~~~~~~~~~~~
> 
> I mean do the container_of_const() in tb_switch_uevent(), don't call
> tb_to_switch_there() then make tb_to_switch() take non-const pointer. Make
> sense?

I mean tb_to_switch() there..

