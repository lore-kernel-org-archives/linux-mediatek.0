Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A52606A337
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 13:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kWEg7RQT;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=MsHvfk7p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=; b=kWEg7RQTgL+jvs
	ZEiyCBgCo9xjYSfVzf2tkMWa2ZB05nxRONqzo5pujofCCnSPmigA4EehTTCWRmwdRc/kOvvTHHlXG
	Sp2zIx4XS2vajK8VFIoUBYJ9uyY/W5ZWtU4xOO57p1VbP8sAKB1cN/pPqWAKfjJriyVk7uo7XFGbd
	Y8UJ+dtwMv9OAdf+cxCjyfbp5sGSP0ASM87xILpWruJN0SjLesRqHLyWSjJQ7HE6dAitwHNrkYCc6
	E4UwA3gpLZ9U63eP8caGeU7Ze+GatgXm5dzsR1iFnKVvWULn0x9d+8qbrowADOfiYFTm2XqzvxcBx
	S8ld+7GSSAvpYZFXytNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkdI-0000000Bcj5-09hb;
	Wed, 02 Dec 2026 13:44:28 +0000
Received: from mail-qk1-x733.google.com ([2607:f8b0:4864:20::733])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkdC-0000000Bchb-2dj1
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 13:44:25 +0000
Received: by mail-qk1-x733.google.com with SMTP id af79cd13be357-9496577d4c4so1463570185a.1
        for <linux-mediatek@lists.infradead.org>; Wed, 02 Dec 2026 05:44:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219061; cv=none;
        d=google.com; s=arc-20260327;
        b=Tuw48wBdp0NrhnQB86oh9KrkeChfJz9gzTNTglFic0rK+GMCzlLw4pPHkf4BOJfegc
         lllLKrTk49E3SgNYMrurbpkIEZX70dt1f3fOu9+wMpYuuJtvj+OPuQBX73Hmp/98qHzG
         mC6GHcU3J3IZQwV2DwEl+KN5/pogOo7Pi4I9e99bJpTc96kWeUpr9ZhrJq0Zxny/pe1j
         9wKxS2S9R8m68RCrLxoFQFbs4JejKOFFvijKcrj1DHD2t3pywfiW/AgHLHwQ3YQy6bZM
         H/usF08uFnxQOmcMIaY3WA4Hx7Xik6KHTjtzSAswtwXUI52Qk1BewbCGnohNywVOyGla
         q9yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        fh=yTQJilReNc8hDcU6/jX6Pqoa7hdu5sPTL+rW/m5JJX8=;
        b=piclmU+uwDg/L2vnQd68OWETd6Wg3660mgpFsJ5ww4//xJCy4XBs2xrXPy1qIdanjf
         E+K1kGcXjZ4Ye5W9lkOuKOWTNe0YITOpZMHeyDktshwBsUpFBi/f4eUVuRSRynpj93LC
         2qIfFW+c9q0huaAM+gwlCHnqtTTotSwtUivva+tSIbLTsAMYwwW9yGROJ4PYXf/TvcDe
         vuKAgVHYsnjBUMSwWEPsX3JVMJ9g8AXGEWZeLxb6/P6pC6oOr2QGRjfn9UpFNyLfdf+u
         fG5V0FzojB0g2wIM325Jc5c48FBieHgO8dXgefWzzsv3CCiobTx3gfAYabceWMdolwW4
         moXA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796219060; x=1796823860; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=MsHvfk7pUjN/LkT3mi5UXqQjOWhSRiOudIQKGVSB6FMx2Ga+g3vFNXrqx5xs5/l5Ta
         Pra5kxAXI6GlBXiOzOLPTvvNuMYxSa7rIeAUy5VEt9s6MMGFrJRoZxLFTBTyRkZyAdcl
         c1yxeS0f+hAC6NbQEW/xIdi7PchcWxIYtolEr7nQ2Qi134912YkBg1t9LGIeqpVpB9kA
         mrvTUGMXbhodpfk66hdSsDC/83jNcyJTiuW3lv/6QFVrOC1KxDvr4IXHD9bEXv80rdFg
         Tgu79D9aK0QTRAvTmOYGpNVFB/RlzYWhM4x4YWVU5wAjkg/8Stw6+ykLSFIhgbxGybIf
         aerQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219061; x=1796823861;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=u//ZYpci4CYn+F+N1AKsCGNcH1Unb5swQJwYOQtJvSoBCWHSdZwOppS1irpgsjPByP
         x+4QVgLWPHlEYIDJ6C0NhdHqkm2ieBrTLmTMfXQ3q1GLvbjlDTeRGkvp/PUwwAipJwJH
         7IuNDNN/kqGnHvv7hKL7LEqZNzI0IMLePeg4w8RhDMCVjX5FWEMapIuZratqbhTVNoo0
         Ph1r0qva+cLPLcpwS9TuUd+jZxScvulkeEF8SFYEKY55fRu31XDKwNZG8NQWaI26/zBs
         HhEmkVYU4i71jHhtjjVgA5NgApw7XQLyRgsyYrb4l8Z+lOgibclUa4pdOa5kLDSygWJV
         SGkA==
X-Forwarded-Encrypted: i=1; AL+hErEwf6rRdcibPw7xN6y/D9qGSwkM+vl47OOlLIks9sMKbj3BaAjSLjdYjVd/GUxK8eeqJk2H2/6R41JlMungVw==@lists.infradead.org
X-Gm-Message-State: APuU4Z84Pjxsar+NMGuImv0VfLnA//uvVOSS+tWX0awKqZYvE6StEgIc
	g8sK3lAqbXK3EkYKss7bjCovR2wsIfgeP65ewHiqigSfe9slOHs271vbK5pN0BF0UTFF4y/VIUb
	hhNFgSOchu9M5nbsLfPbW2EE4mRZlLVt2hZ1+jFPPGA==
X-Gm-Gg: AZFdTZcGM0TGNQvP5bTDrOo8rhUkEzvroIcdH0EDjK0o0bm+F2A6odDV1x0n6a2tN79
	LibzkqKpl3o9l8WPk3B9tRnJTjEFpQOTkdlSRFeALKt7O/6YC7aLjtUvCGDfSG6BEAgT/CsFc7R
	d4yIXSIwCLfMyYH6pTl3GQiwkCs80ZMaiEaZEg3MRv7WYUTj0J/GRnITcHcMgi8caB5g+z8PIdh
	+tLzjdsIirQbd2nx/RsHrywNvQ107mKyx5/DUlVRjJdeT/2zQ0VQAEQ7Hspobil4m/mWAVK9nwi
	OAP7GIMvYH/Q9LZ8AFWodhBu1ECd4q2ZcpzRxn8KAGV9jdO5wj1qVv9CJO5PeblV4cysWGJ2OqB
	hFsPaqJci2KdExhsC3QpDu+GoDzwoZ6o5oDl8oRlQIZfjMMSiAwvkQ7pydUtw84DB0e4mRA==
X-Received: by 2002:a05:620a:1a09:b0:93f:22af:ccdc with SMTP id
 af79cd13be357-949b340223bmr7157805485a.4.1796219060398; Wed, 02 Dec 2026
 05:44:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202032044.1705331-1-ericcurtin17@gmail.com> <aw_jWZ_swp33wzh7@gremlin>
In-Reply-To: <aw_jWZ_swp33wzh7@gremlin>
From: Eric Curtin <eric.curtin@docker.com>
Date: Wed, 2 Dec 2026 13:44:09 +0000
X-Gm-Features: Aa3M54oSStCtf0fr_ZCIJRFm-L9c-4-7fpSwYr_5KTl-ubkqjftmQXy5q7qEtfU
Message-ID: <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org, 
	Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Muchun Song <muchun.song@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Sabrina Dubroca <sd@queasysnail.net>, 
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Richard Cochran <richardcochran@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Russell King <linux@armlinux.org.uk>, Samuel Holland <samuel.holland@sifive.com>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Gary Yang <gary.yang@cixtech.com>, Fugang Duan <fugang.duan@cixtech.com>, 
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Heiko Stuebner <heiko@sntech.de>, Guo Ren <guoren@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, linux-security-module@vger.kernel.org, 
	netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, sophgo@lists.linux.dev, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, bpf@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-renesas-soc@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org, 
	llvm@lists.linux.dev, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_054422_701191_F0AC0279 
X-CRM114-Status: GOOD (  25.64  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 9:36=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> Obviously NAK to this, and everything you're doing. Stop.
>
> On Wed, Dec 02, 2026 at 03:17:36AM +0000, Eric Curtin wrote:
> > From: Eric Curtin <eric.curtin@docker.com>
> > The patches here convert RDMA drivers. They apply on top of the core se=
ries
> > [1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independen=
t
>
> The 'core series' is you taking somebody's previously submitted work, fee=
ding it
> into an LLM and putting your name on it.

Could we avoid telling fibs please? The previous work is attributed
for, one of the
places is literally one line under where you left this comment? The
previous work, is
also 2 years old. At some point it should be ok for someone to pick up
and continue
working on a feature. We can safely assume I think, the intent for the
original work
was to iterate on it and get it into a mergeable state.

I'm hoping to first iterate on the original patchset from yesterday,
pausing this one.

>
> > of each other. Patches authored by Ryan Roberts come from his v1 [2],
> > updated for v7.4-rc5. The full tree is at:
> >   https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2
> >
> > Testing: allmodconfig with the option enabled builds cleanly on arm64
> > with all of these applied, and the defconfig kernel boots to userspace
> > with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
> > this series is not otherwise exercised on hardware.
> >
> > Tool use: these conversions were prepared with an LLM coding assistant
> > (opencode with Claude Sonnet), driven by build errors and followed by a=
n
>
> Sonnet... *shakes head*.
>
> > automated review pass. I have not hand-audited every patch, so please
> > review with that in mind and tell me where you would prefer a different
> > approach for your subsystem.
>
> "Please donate your actual human time to stuff I got an LLM to do and do =
not
> understand."
>
> >
> >  .clang-format                                 |    807 +
>
> <... 12 MiB of text ...>
>
> Sigh.
>
> Please stop with this, you clearly haven't a clue what you're doing and w=
e're
> not interested in your faulty AI slop, thanks.
>
> --
> Cheers, Lorenzo

