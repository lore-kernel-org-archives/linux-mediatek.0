Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8BA606A327
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 14:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eWKCY17B;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJj264zV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0a7lAfU/fWkN7zROIuFt8qiDUAC0tHehB2sOD7sZrLI=; b=eWKCY17BSvqlSzS6T2h330ugvT
	+D3vvGlIFfK9BOFfkWrzlqb6VTOBl/SBmfvi5XzZ3QkCz0hye1ftfs7GaZ20SvU6PGmfzXwsY5Pv0
	4h4RybR5rknRq38LxDeZuKEZot4sTYpapJ1o2KysJv6Lo6uzwfpzbVnn1flWD1lcZBeNnkew+ohyw
	CzM7brpVgc/aBt+YPnDfb23vVPgHM32FPCzuPfU9/GUYpjAh5vr9gKehr3jYM34BtoZilxys3f9WC
	fqRrsXdMnGAMmvPRtA8HWDu/p8uAgPvy0sM29xjp7cEzHf2jrQfGwUHrJrxChmdWIr00+ckKBPZ+v
	e3mJ5e/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf3e-0000000FUhj-1COz;
	Thu, 10 Dec 2026 14:23:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf3d-0000000FUhN-0QOa;
	Thu, 10 Dec 2026 14:23:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C4437416B4;
	Thu, 10 Dec 2026 14:23:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DD821F00A1B;
	Thu, 10 Dec 2026 14:23:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912620;
	bh=0a7lAfU/fWkN7zROIuFt8qiDUAC0tHehB2sOD7sZrLI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CJj264zV+hsRivmShK/M4qGzLl72TOUWSIsCOPco7TrwiGxwzuOPUvmCR8u83d0uz
	 cLUNcErAAyvqd5f2Aj4W+WKf/4BlXTMie0F2MlkZobjP/pQC9m/psj5MCIMcXgag97
	 i1Wj56p2Gl2EWHAKUFUan/8Nk44GNQLgY/n83DE0YNEHA0EgFB152i0QFzCnbu9LYv
	 VhFPdPK7sE0nU5EqZEhMZBU0M2jTe984bIZClfWCkaotMyzUaTnIS9xHS6kqlBOk7j
	 LtIskyQReIYLFFebR4dFJ0LIiJ9sM1BA4wr25qug+npLK6OrgTByF3VCGp945UEUxc
	 aYa0PNTi2T1AA==
Date: Thu, 10 Dec 2026 16:23:34 +0200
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
Subject: Re: [PATCH v4 00/14] thunderbolt: Add platform NHI driver and
 modularize PCIe NHI
Message-ID: <20261210142334.GC14338@thinkpad>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261209062545.GF210128@black.igk.intel.com>
 <84e49d1e00fd7cf5e8e24e2a6d289e3048c6a59d.camel@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <84e49d1e00fd7cf5e8e24e2a6d289e3048c6a59d.camel@mediatek.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, Dec 10, 2026 at 08:13:03AM +0000, Chunfeng Yun (云春峰) wrote:
> Hi,
> On 三, 2026-12-09 at 07:25 +0100, Mika Westerberg wrote:
> > Hi,
> > 
> > On Sat, Dec 05, 2026 at 04:33:25PM +0800, Chunfeng Yun wrote:
> > > 
> > > Chunfeng Yun (13):
> > >   thunderbolt: Fix error handling and unwind paths in nhi_probe()
> > >   thunderbolt: Prefix NHI core symbols with tb_ and tb_ring_
> > >   thunderbolt: Internalize non-MSI-X interrupt request and work in
> > > NHI
> > >     core
> > >   thunderbolt: Encapsulate router device type checks in switch.c
> > >   thunderbolt: Move rpm_complete bus walk to domain.c
> > >   thunderbolt: Consolidate domain and NHI teardown into
> > > tb_nhi_remove()
> > >   thunderbolt: Move ICM mailbox functions to icm.c
> > >   thunderbolt: Decouple ICM probe from NHI core via .select_cm hook
> > >   thunderbolt: Make nhi->ops optional
> > >   thunderbolt: Add platform NHI driver
> > >   thunderbolt: Increase the lane adapter link-up timeout value
> > >   thunderbolt: Decouple the waiting time of TB_PORT_UNPLUGGED and
> > >     TB_PORT_UP
> > >   thunderbolt: Drop WARN_ON() in tb_disconnect_pci()
> > > 
> > > Konrad Dybcio (1):
> > >   thunderbolt: Make PCIe NHI support opt-in
> > 
> > This is great material in general. There were points, I sent reply
> > for them
> > separately.
> > 
> > I think the patch 1 and then the last 3 can be taken already through
> > my
> > next tree as they should be independent on the rest of the series and
> > should be useful for others. Let me know what you think.
> 
> That sounds great to me! Please go ahead and take patch 1 and the last
> 3 patches through your next tree.

I now applied patches 1, 12, 13 and 14 to my thunderbolt.git/next. I
dropped both Fixes tags. The first one is on probe error path that is
not something regular user is expected to experience, and to the
WARN_ON() I don't think it deserves it at all.

