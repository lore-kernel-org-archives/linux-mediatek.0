Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59054606A32E
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 14:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NA2noO8C;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZ8CWblP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bvsrycwcp3ETyUlRd7zLuOGGY1DCsDELMKfPJbRaUoA=; b=NA2noO8CLIygg6x1CT3L8TTVj3
	EhDIfPGYUWgPxJ6+TUeBvaKHLieIed4cJE+SwMKonOmbXG4mQf87nRUQs0zkk+ib+hqJFl2mo15gF
	+O8XO4NSriWo3eik7ebVJN7HFQmI06mfiurqjJNjFVFZ1B7yDvcYg63iVfbGW3NldsStgdhk/Qr1o
	BWLATvQRewlhzntkw2r6oDPhAkJ3SXfsmPxjZPtOOQhQCMIZgm3LqSLbPMBATPjjWdssFQg06/f62
	4M1bPXG5pZILAXzW7eNPifq8pkXHLTA+gDUcLfRTLC7wrmaNjlFx2I7Gk0wEhLt0ICCMoxAWGXKzq
	9oQ9Jvfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf4z-0000000FV8l-0Owv;
	Thu, 10 Dec 2026 14:25:05 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf4x-0000000FV8I-1yyL;
	Thu, 10 Dec 2026 14:25:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ABDAF62A0E;
	Thu, 10 Dec 2026 14:25:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27AEA1F0092B;
	Thu, 10 Dec 2026 14:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912702;
	bh=bvsrycwcp3ETyUlRd7zLuOGGY1DCsDELMKfPJbRaUoA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kZ8CWblPEY3Rq+1F8SxjCKyuX6V/wbqSjCCPx6q9g1WcK+KI0Qq++3F5nmqfeW2JC
	 1uVd1vwEhkM0BW2r+Bqx8zISFpRpafAmtJbMr41cJJmYWQyc527NX6dHKtgnwjOfld
	 HJwux/F7THkhC2xXp4MDCsHtXIZJIzVIv9ABsSU8b/KI7vNRzwFZGy6+H1QDz2fVP3
	 G1rgds98eY8Rv+tpUf9vfRlNTECjg6ywXPXLb0TVyKARp1g+yYXHQ4aVeGKnWqqr8w
	 JfWn0o10lnNUZSI3SrxG01IBKbm6CC0o6Ttjgggu1zIemviAQoPGmvPm957WO0qWJe
	 3wVbq0k49nySA==
Date: Thu, 10 Dec 2026 16:24:56 +0200
From: Mika Westerberg <westeri@kernel.org>
To: Chunfeng Yun =?utf-8?B?KOS6keaYpeWzsCk=?= <Chunfeng.Yun@mediatek.com>
Cc: "mika.westerberg@linux.intel.com" <mika.westerberg@linux.intel.com>,
	"konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	"YehezkelShB@gmail.com" <YehezkelShB@gmail.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"sven@kernel.org" <sven@kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"andreas.noever@gmail.com" <andreas.noever@gmail.com>,
	"matthias.bgg@gmail.com" <matthias.bgg@gmail.com>,
	"linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v4 09/14] thunderbolt: Make PCIe NHI support opt-in
Message-ID: <20261210142456.GD14338@thinkpad>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-10-chunfeng.yun@mediatek.com>
 <20261209061258.GC210128@black.igk.intel.com>
 <a6b3ef8ed1aef85fa421cb46792357ca9b591a51.camel@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <a6b3ef8ed1aef85fa421cb46792357ca9b591a51.camel@mediatek.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, Dec 10, 2026 at 07:07:24AM +0000, Chunfeng Yun (云春峰) wrote:
> Hi,
> 
> On 三, 2026-12-09 at 07:12 +0100, Mika Westerberg wrote:
> > Hi,
> > 
> > On Sat, Dec 05, 2026 at 04:33:34PM +0800, Chunfeng Yun wrote:
> > > From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> > > 
> > >  
> > > +obj-${CONFIG_USB4_PCI} += thunderbolt_pci.o
> > > +thunderbolt_pci-y := pci.o icm.o
> > > +
> > >  thunderbolt-${CONFIG_ACPI} += acpi.o
> > >  thunderbolt-$(CONFIG_DEBUG_FS) += debugfs.o
> > >  thunderbolt-$(CONFIG_USB4_CONFIGFS) += configfs.o
> > > diff --git a/drivers/thunderbolt/ctl.c b/drivers/thunderbolt/ctl.c
> > > index 965988b18608..96717a0a94b1 100644
> > > --- a/drivers/thunderbolt/ctl.c
> > > +++ b/drivers/thunderbolt/ctl.c
> > > @@ -9,7 +9,6 @@
> > >  #include <linux/crc32.h>
> > >  #include <linux/delay.h>
> > >  #include <linux/slab.h>
> > > -#include <linux/pci.h>
> > >  #include <linux/dmapool.h>
> > >  #include <linux/workqueue.h>
> > >  
> > > @@ -96,6 +95,7 @@ struct tb_cfg_request *tb_cfg_request_alloc(void)
> > >  
> > >  	return req;
> > >  }
> > > +EXPORT_SYMBOL_GPL(tb_cfg_request_alloc);
> > 
> > I think I commented this last time but we should not need to expose
> > these
> > to the glue code at all.
> I find it is called by icm_request().

Right, I missed that we have icm_request() using the control channel as
well. You can ignore this comment then.

