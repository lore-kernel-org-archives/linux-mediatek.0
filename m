Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D62D606A31A
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 17:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m5k/P0Q6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=AWjHIHNJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WeZfnzrFnpvYuCk604nWScx225ElJ5armtpys3E9Ug4=; b=m5k/P0Q6Krd1SbVQjnTBTw3CLD
	maucwUvVNTev6OcdmeLMDcWPdM04fIhTcyhtpFBbeFbjJI4iuv/UNnCk8+hauVpQNQNEyk0xNb+Ta
	YCFWdCJbeXshmDQLDazvTRfEFqb3VumlyuIXgm6/r7ebsFqli6XaODeUELn0dlcz1qYa39NJRhv7f
	fCL9jaoq2YC2jIRE5RRDJQvVGzmLnrxsvWkFTc7NBeqY7FTe2nkXtmhQuk1UQZ6cGlDqA2vg1meEs
	9HR1bJNvNCUE+0bc+bAOD07qs7tMS3DdvucJIizK36fuIG8h6T+N9ByoJh+nGf58DEiUSMGnRjgKh
	ujW/4ZAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQEO-0000000DwC5-0rYk;
	Wed, 23 Dec 2026 17:34:28 +0000
Received: from sender5-op-o10.zoho.com ([165.173.182.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQEL-0000000DwB7-0sZ9;
	Wed, 23 Dec 2026 17:34:26 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1798047260; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=UdMcHSPIfrO2hedFzxrfy2VK/Be/sP4y+umHVwL4KYYKHTlE4SaEM5oWuK648c80f9M2SMwLVQD41xpk+1kJ8584J5pO/W4t/m7Z4h9ji5/yZmbGgzRcINL5wfuiN4RfgSQzkOQPcZmyD0uvee846WBB9PYllSxc5Ku6c1RKVzI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798047260; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=WeZfnzrFnpvYuCk604nWScx225ElJ5armtpys3E9Ug4=; 
	b=C10SpxdB+XAGiw8TmabZb5pKDvnJ1DuFJq+5q5oLzdw2ZqN95uXJEVGF4ssWP+48mfpE+EmH5h+/Okaz0mLPAfkW1HjJ6F3UbNBn+r6C7DqpNKfYrnM3PgimLlwWHUos9c10YS7lR8eH5+LJcFXGMjYDOLzD6ixhzzw+UN2E6LA=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=AWjHIHNJmm1zulHC+szRANxAEi5DbeOfSGWu6AE+YyuTs8YBNIVqKlkWotdGH2lTW250Q8vrHRBsgGH4WeLgXaWS3EUsCOUKvvD2qAnBhFjGUN8JJB9vIu6fxunm1vDelVS9NXIlm5RsmV3WH6gfvpeEXwQzf9rWx0u2dpPpJxA=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=WeZfnzrFnpvYuCk604nWScx225ElJ5armtpys3E9Ug4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798047258701959.529452920863;
	Wed, 23 Dec 2026 09:34:18 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Chia-I Wu <olvaffe@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 venkat.yadlapati@yahoo.com, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH] pmdomain: mediatek: mtk-mfg: Fix the size of the nvmem device
Date: Wed, 23 Dec 2026 18:34:14 +0100
Message-ID: <SEOyWQzgSl6zM_vb6aUIpw@collabora.com>
In-Reply-To: <CAPaKu7T_s_pwgkMfbcs-r7xM4BEmR2MPqC+iZD40nwywX=QXuA@mail.gmail.com>
References: <20261213-aries-mfg-nvmem-v1-1-9d0f6072312f@yahoo.com>
 <xXEs2_9tQVCNntLLbwd9Og@collabora.com>
 <CAPaKu7T_s_pwgkMfbcs-r7xM4BEmR2MPqC+iZD40nwywX=QXuA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_093425_303504_9220E9EA 
X-CRM114-Status: GOOD (  32.05  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Saturday, 19 December 2026 02:16:20 Central European Standard Time Chia-=
I Wu wrote:
> On Mon, Dec 14, 2026 at 4:31=E2=80=AFAM Nicolas Frattaroli
> <nicolas.frattaroli@collabora.com> wrote:
> >
> > On Sunday, 13 December 2026 09:32:48 Central European Standard Time Ven=
kat Yadlapati via B4 Relay wrote:
> > > From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> > >
> > > The nvmem device is registered with a size of 4 bytes, but its only c=
ell,
> > > the shader present mask, is at offset 0xd8 of the shared memory. The
> > > nvmem core then refuses to read the cell with -ERANGE.
> >
> > I don't see how this worked for me but wouldn't work for you, so
> > I'm pretty sure the difference here is that your DT is doing
> > something differently.
> >
> > Plus, I don't see how you can get -ERANGE from a read from the
> > nvmem cell. nvmem_reg_read and its children don't have it,
> > and I don't see it in its parents either, e.g. nvmem_device_read.
> >
> > So please elaborate what's going on here, because currently this
> > looks like a sensible-sounding but incorrect change.
> I am seeing the same issue on v7.4-rc7. I think this is caused by
>=20
> commit ae35ac13e1a527e9daae791598cbb1c11e0026f9
> Author: Sanman Pradhan <psanman@juniper.net>
> Date:   Tue Dec 1 23:26:56 2026 +0000
>=20
>     nvmem: core: reject reads and writes beyond the device size

Then the fixes tag should point to that commit. Honestly that seems
suspicious anyway, it changes the meaning of the device size. I
specified it as meaning device size as in bytes accessible, not as
in size of address space.

>=20
>=20
> >
> > >
> > > Make the nvmem device cover the shared memory, as its read callback
> > > already expects.
> > >
> > > Fixes: aeb6d7c676f9 ("pmdomain: mediatek: mtk-mfg: Expose shader_pres=
ent as nvmem cell")
> > > Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> > > ---
> > > The shader-present nvmem cell is at offset 0xd8 of a 4 byte nvmem dev=
ice,
> > > so panthor's read of it fails with -ERANGE.
> > >
> > > Found while adding the MT6983 (Dimensity 9000) GPU of the OnePlus Pad.
> > >
> > > I used an LLM-based coding assistant to help write and split this pat=
ch.
> > > I reviewed every change and tested it on the OnePlus Pad.
> > > ---
> > >  drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 2 +-
> > >  1 file changed, 1 insertion(+), 1 deletion(-)
> > >
> > > diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/p=
mdomain/mediatek/mtk-mfg-pmdomain.c
> > > index a52e71b3912a..e6e4be81016c 100644
> > > --- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> > > +++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> > > @@ -888,7 +888,7 @@ static int mtk_mfg_init_nvmem_provider(struct mtk=
_mfg *mfg)
> > >       config.dev =3D dev;
> > >       config.read_only =3D true;
> > >       config.priv =3D mfg;
> > > -     config.size =3D 4;
> > > +     config.size =3D mfg->shared_mem_size;
> > >       config.word_size =3D 4;
> > >
> > >       nvdev =3D devm_nvmem_register(dev, &config);
> > >
> > > ---
> > > base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> > > change-id: 20261213-aries-mfg-nvmem-b155050b80d4
> > >
> > > Best regards,
> > > --
> > > Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> > >
> > >
> > >
> >
> >
> >
> >
> >
>=20





