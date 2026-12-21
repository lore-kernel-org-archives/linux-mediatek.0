Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3967C606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 22:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bl+h0D++;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WP4uEymv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=b4uTXLFXnoJVOmPIfZoasIz/rrzQth3VzNCLzl6bTf0=; b=Bl+h0D++uV69xj
	vXNassq0/f1875itHP1qmZTao0H0LtRKCIOfbL0IVURvp6gfh9PS46s8849zUKYEtOZygi8lZl8rw
	NUfpRk6y+CvcmIK+Tl+j7UT+exA6Rl/h/PKGND55pCeV8mTIJq0iy35wrVJPENMHIyQwaeNvA49gY
	1OzUK/SjH46vrYjdkaNjKSkc6U3itg+LIP0ViKTrVVReWqtkKaNcQUEc8TVvqiw42osaFqWO7pG+Z
	cby6D6GvmY3n330692h1Te0mogyE9Ch62F0VGcIRpFff9FSmEKyfJCXCnTZEEeMHbwJqeHT7rIhuE
	yo3iDea5rKVpm2/S6SwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflv0-00000009J3r-3qWd;
	Mon, 21 Dec 2026 22:31:46 +0000
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflux-00000009J2l-3SdI
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 22:31:45 +0000
Received: by mail-lj1-x22b.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso2930171fa.1
        for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 14:31:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797892302; cv=none;
        d=google.com; s=arc-20260327;
        b=IYvoJ+YTzqzGwyOPjubXzdVFe9bYnq2HzwreA8aPkxwqzV++qzZ+uv/KY9xd4tf2go
         ZvXW8cEIU/JTsIyJw1DRyyP+hSTaQawoVTOSGJszHcWUZhd6AkfYsE3AbiSyIWAJ/1Gp
         dVrfTtdQ5sIH9sTAGm+WafhWXfOxwl1XhDokw21z96p+x7cowMKaPWJrRjMW/AAqobqN
         rrHlfF4f4c1vOX6R6kiIuOTgy96uhsvUWARcPHk13Crt9GZxo7iUb2JyfPk3vMPpYiQj
         uGIzwCrOx2rb3k2nDYmkmuOH5ilyW9/vPNHQEt8h9hOMp6u//m5tfLcvHxsqjtR3deGe
         OdmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b4uTXLFXnoJVOmPIfZoasIz/rrzQth3VzNCLzl6bTf0=;
        fh=CxUaQnvpo5Ka4ab4om/IMkC5YHlj8yhMYI2cI5ZNySY=;
        b=K6LeIgxHFDZnoS7o9DhzYmVz35IiEmDYeZ+dnrYqFBdSF6soNTjhP3PNX35pJv0uQO
         i5w07lLCJEfKyDqv6PYH3fpDAEG1dA1SMMpilrFTAvdD7sCWKLbx9OWUXYQ8Dty6DR0q
         ug5KCE6F/48oCD3qvQgq8SVqENvowvhOWr2YJ9M7FcHjBodiHZ9gSOtqg8t9xpnqDHi9
         +RqbGVFZ7qDAKCTZzWr65MyA29fBmhtxLfqzh+WGhlH+rGSlHdkLNfkHApThV8U/jQWk
         GD2KsThqBHZzXoViuGO1XLQogN57yQYRNr//t0RZJWu86nRrkzHiYQygOTczaZMhdp4O
         PMAw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797892302; x=1798497102; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b4uTXLFXnoJVOmPIfZoasIz/rrzQth3VzNCLzl6bTf0=;
        b=WP4uEymv9+u1w1VNxUHi0CDUBMfDRTVIy0PbdvDTH8puA6NZSd7rd87c1q0ciDltOW
         82gNqhnM2DH190ZR4Hv9bOp0glo+vmD4PnYbM6AiphpOFLwUkmuNsbPzUhLBedPAd1/K
         vbfEWsjs938QM6izW4QcLv8rcrGgcTlohKrVWXFUhRnBV2iWf+yI9nqVFt95ue1ljPc0
         NHLV9j+ZXWqONLqNEzcvEQJVoZMKe0bu3Bjs9rX0kA/1R0x/52krEh14VClTX8/6MLn0
         URpAmhkhQzBct4yKZ88JV+MJ3lRd0odKuGfb+9CuIp1fhuqBo0Q9XO2s8VBRuMeEe2Vo
         BbZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797892302; x=1798497102;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b4uTXLFXnoJVOmPIfZoasIz/rrzQth3VzNCLzl6bTf0=;
        b=bPuEvBtGGK7t3ELuSFuKS+hr2GTO7BWzcjG3nYxTvVgIQxhQARRdwq6uTgb7cmF2uu
         Oi6kWcCfwxAK1FYAoGCM7HbMbiunipY6OA7IZyWZvNwhdBy3COW6hOFiYhthC1F3zLt5
         geAbJu3bxtjDDBlnbOhTeMhhBM5jbMDFux1Nay5KnBfIxDs6S8TU1hfFNcoBF+7P0Udv
         3pndC4t+WmdhuRpaIz0g/JzUqNGlqu7qFWQYNkQ9Dyz5cYJ34qdbM2kXuZZb5bODC3cz
         WPxinhl69yenkooP65oDAPjWOOBdkUFo6w46PKYzpFM3BiG5HD+cvstFyIBnYiUWPzRW
         FYRw==
X-Forwarded-Encrypted: i=1; AL+hErH65UQyB1KpiaOliaW8OFQHBath4kv09Lx4PYo7yUBMExwxI9Z2iIoqCIxy86B+ImVElNByQWwRBWSAmHB9vQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFewq74Orw5oRcaPYnZXYg4wjivEMFi4uLu93mKq7dFDjh4IOKn
	TLyMrKjc+KnGEEbikNMoTLU1u/HrtztpcIEg9hJ/0IOAQALusJnz8OkUhAY4PFn7pkZRAeY/UKK
	tN6XN4+6QbpTedWPhAlKyt3DUbFBBeZXPmhdKZqiT
X-Gm-Gg: AZFdTZfd8mnvWAPb+eKSD0i3k2WTMzHoMndmq1wePxMIp18ugC16UzE84cCT1nWGiYf
	ldDdiMUa6ySZT+Qou0XoJLJVMgl95OGlmvrTWGMFkNls3n1K2Tbdf0S3GPzKjOMfWe2VLyRFjEP
	UyoSJiFFm8PUiTRGbeT/k/QkF9ufV3XrFQ+/LeDFNqeksYyY6Kafl9/T20l2sOLKLcOjjYzsKVN
	RlNsAEuySFxvGCYi2/Qj5j+PR74ftmaJmkZ00DHJeKrsGDJgfPlxfydD1s/fUpypZPavLxzovnU
	vhz6EE59Z6Up8+bAu3zdp+qAHfHuvcfiQkP02K1zjZF7TA4umj3QP1sjWZnZzKVsaZyuIDqRVoe
	S+9CM/iedxdhmLrncB54zVz5DI3wtCAP5xuOObvWAUgKXMtz/XIHPorqnvnCFDThZ3u5WBcxOCR
	0s4hHjUvVOnDapu1AQLq5fYKqukZchgQOvr+1/kxyu/j3rnH5Tjo2fTlQ9
X-Received: by 2002:a05:651c:b08:b0:3b0:277b:5632 with SMTP id
 38308e7fff4ca-3c253f37dbemr380271fa.15.1797892301075; Mon, 21 Dec 2026
 14:31:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261012-feat_link_cap-v3-0-7517f4aba0f3@bootlin.com>
 <51ec15feef9a88e460ab6fefc48b5b982f4857c0@intel.com> <dfe3ce17-8153-4cd1-b9df-fe0d61cec9c4@bootlin.com>
 <20261116154931.GA1763340@killaraus.ideasonboard.com> <20261117091117.GA1851633@killaraus.ideasonboard.com>
In-Reply-To: <20261117091117.GA1851633@killaraus.ideasonboard.com>
From: Manasi Navare <navaremanasi@google.com>
Date: Mon, 21 Dec 2026 14:31:29 -0800
X-Gm-Features: Aa3M54ri7kI0B-Z5kRK7HgzeuIXXB0nK4xz2iZBWWBK4Q7B6xN3viOUvGX79HYQ
Message-ID: <CAMNLLoRuiwJiRnYKwCDcffmVSp8i8xp5_S9ZRRmNQmcABfWGeg@mail.gmail.com>
Subject: Re: [PATCH RFC v3 0/8] Add support for DisplayPort link training
 information report
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Kory Maincent <kory.maincent@bootlin.com>, Jani Nikula <jani.nikula@linux.intel.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rodrigo Vivi <rodrigo.vivi@intel.com>, Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
	Tvrtko Ursulin <tursulin@ursulin.net>, Andrzej Hajda <andrzej.hajda@intel.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
	Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Daniel Stone <daniels@collabora.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Mark Yacoub <markyacoub@google.com>, 
	Sean Paul <seanpaul@google.com>, Drew Davenport <ddavenport@google.com>, 
	Louis Chauvet <louis.chauvet@bootlin.com>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, intel-gfx@lists.freedesktop.org, 
	intel-xe@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_143143_914108_1A730979 
X-CRM114-Status: GOOD (  46.02  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you @K=C3=B6ry Maincent  for the RFC patch and thank you @Jani Nikula
 and @Laurent Pinchart  for your feedback here.
I think the effort started here as a requirement for our userspace to
get more diagnostics after the kernel has successfully link trained
after certain fallback.
This is useful to even just pass it to our UI in a diagnostic/debug mode.

So to keep it simple, we would want the link info link rate and lane
count at which the link was trained and as Jani suggested
it would be good to have info like max available bandwidth per
connector exposed to usersapce, this will be far better useful
since the userspace can request a mode based on this rather than
playing a fallback based on atomic check rejections.

Regards
Manasi

On Tue, Nov 17, 2026 at 1:11=E2=80=AFAM Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> On Mon, Nov 16, 2026 at 05:49:31PM +0200, Laurent Pinchart wrote:
> > On Mon, Nov 16, 2026 at 04:13:52PM +0100, Kory Maincent wrote:
> > > On 11/16/26 14:10, Jani Nikula wrote:
> > > > On Mon, 12 Oct 2026, Kory Maincent <kory.maincent@bootlin.com> wrot=
e:
> > > >> DisplayPort link training negotiates the physical-layer parameters=
 needed
> > > >> for a reliable connection: lane count, link rate, and optionally D=
isplay
> > > >> Stream Compression (DSC). Currently, each driver exposes this stat=
e in
> > > >> its own way, often through driver-specific debugfs entries, with n=
o
> > > >> standard interface for userspace diagnostic and monitoring tools.
> > > >>
> > > >> This series introduces generic helpers, for exposing DP link capab=
ilities
> > > >> and state as standard sysfs entries.
> > > >
> > > > So how did we end up with sysfs here?
> > >
> > > In the first RFC it was in DRM properties. I presented it in the disp=
lay
> > > hackfest in Nice last years. People suggested to use sysfs instead bu=
t
> > > if the need appears later in the development move back to DRM
> > > properties. I first though DRM properties seems better as it is the u=
ser
> > > interface used by distros but I had no strong argument about the chan=
ge
> > > to sysfs, so I moved on to it.
> > >
> > > >> The aim of such development is to guide users to select the most s=
uitable
> > > >> DisplayPort connector for their needs. For example, if you have a =
USB-C
> > > >> hub with lesser capabilities than your computer=E2=80=99s native D=
isplayPort
> > > >> connector (such as HBR2 versus HBR3 support), the system could rec=
ommend
> > > >> connecting high-resolution displays directly to the computer=E2=80=
=99s port
> > > >> instead of through the hub to ensure optimal performance.
> > > >
> > > > I do wonder how all this is supposed to work in more complex real w=
orld
> > > > scenarios, though.
> > > >
> > > > I believe the user primarily cares about *modes*. Which display mod=
es
> > > > can be used with each display/connector pair.
> > > >
> > > > With the low level link information, are you proposing to compute t=
he
> > > > required bandwidth for modes in userspace? I think it's going to be=
 a
> > > > lot of work to compute the bandwidth requirements, taking into acco=
unt
> > > > DP SST vs. MST vs. UHBR and DSC and bit depth and everything, and y=
ou'll
> > > > still miss any driver/GPU specific contraints. Or are you just prop=
osing
> > > > to match the physical characteristics only?
> > >
> > > This is a requirement from Google, yes they want to compute the
> > > bandwidth for modes in the userspace side.
> > > @Manasi could describe in detail how would you implement it?
> > >
> > > > Given all the connectors and displays and their modes on a system, =
you
> > > > could estimate a) for each display, what modes could be used on eac=
h
> > > > connector, and b) for each connector, what modes could be used on a
> > > > display, if connected. From the user POV, they could be shown why s=
ome
> > > > display mode is not available on the current connector, and crucial=
ly,
> > > > on which connector it could be available.
> > > >
> > > > In general, I'm wondering if you're really after higher level
> > > > information, something like "connector max available bandwidth
> > > > with/without DSC", that would more directly map to the user needs a=
s I
> > > > see them than low level link details.
> > > >
> > > > Do you have the userspace somewhere? That's needed for merging UABI
> > > > anyway [1].
> > > >
> > > > [1] https://docs.kernel.org/gpu/drm-uapi.html#open-source-userspace=
-requirements
> > >
> > > I wanted to add it to IGT GPU tools, but I was hopping for community
> > > review on this RFC before the IGT development.
> >
> > Note the following requirement:
> >
> >   The open-source userspace must not be a toy/test application, but the
> >   real thing. Specifically it needs to handle all the usual error and
> >   corner cases. These are often the places where new uAPI falls apart
> >   and hence essential to assess the fitness of a proposed interface.
> >
> > I think think IGT qualifies. An implementation in a desktop environment
>
> I meant I *don't* think IGT qualifies.
>
> > would likely be needed.
> >
> > > >> The new drm_dp_source_set_caps and drm_dp_sink_set_caps helper exp=
ose
> > > >> source and sink training capabilities to userspace via sysfs attri=
butes
> > > >> under dp_link. Finally drm_dp_set_cur_link_params helper is provid=
ed to
> > > >> report current link information at runtime.
> > > >>
> > > >> Three drivers are updated as reference implementations: i915 (dire=
ct
> > > >> connector path), ANX7625 and MediaTek (via the bridge connector fr=
amework
> > > >> using a new DRM_BRIDGE_OP_DP flag).
> > > >>
> > > >> Here is a sysfs example:
> > > >>
> > > >> cur_link_info_dsc            sink_link_caps_nlanes
> > > >> cur_link_info_link_rate      source_link_caps_dsc
> > > >> cur_link_info_nlanes         source_link_caps_link_rates
> > > >> sink_link_caps_dsc           source_link_caps_nlanes
> > > >> sink_link_caps_link_rates
> > > >>
> > > >> 1620000 2160000 2700000 3240000 4320000 5400000
> > > >>
> > > >> 1620000 2700000 5400000 10000000 20000000
> > > >>
> > > >> 5400000
> > > >>
> > > >> This series is rebased on top of drm-misc and may conflict with th=
e
> > > >> current state of the drm i915 tree. Which tree should pick this up=
,
> > > >> given that it mixes core development with driver changes?
> > > >
> > > > For development, please just base your work on top of drm-tip, and =
the
> > > > tree(s) will be sorted out later.
> > >
> > > Oh, ok, thanks you.
>
> --
> Regards,
>
> Laurent Pinchart

