Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66248606A31A
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 09:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=09hK+DkO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JoERje+y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LhNJFpWwAdXm/errFeDgg9cOrjom3dxTrp+F4Gj82Jg=; b=09hK+DkOMPmiifD+J1AwoksD5X
	o9YgoCsgOrhcjPCaF89ULAm/TlWnaAWrqBJd3FQ/bx82dZ02ec6C9sxWtu5ylQqHXA2wkVhskwRCZ
	D+IOMPZiAZSXTV3ZOWu8UV6wnXZegmo6SmhFscbznlOET/X0JkKiUzw8qEpXtO0Q6EyNfpDdrH3SC
	wpdPQY9ODs1EbCMwInx18TwVwBCbvcy8gnMvA8kuCL+xODb0STQc4qtqNVs5nBnYIdyRBeU29M6EN
	PF2CmLOQKs1JgiMiDHHwUoXCFlFKGgb+UGi7wwIn24TPmLvUTANaycuxnuWzddAfU6nmFePD2fSz3
	2N1Ua6xg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYglT-0000000As3m-3MKi;
	Wed, 02 Dec 2026 09:36:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYglR-0000000As3L-2IEF;
	Wed, 02 Dec 2026 09:36:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 46D7B402FD;
	Wed,  2 Dec 2026 09:36:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 883151F0089C;
	Wed,  2 Dec 2026 09:36:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204196;
	bh=LhNJFpWwAdXm/errFeDgg9cOrjom3dxTrp+F4Gj82Jg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JoERje+yJEVAP7daT6AJUw3y4IFcWZwYpvm5V6ajCYbgnMfNqsr9SdaWMCoF2cJTC
	 6aQsu0V22p9q8gwJOGXDSOFCEWzzBiZHrdd/l5eI0+hDML4WcHmuCZeCKedXaUzy8K
	 RQA625Gujj1PSTEo0ypZHy04T1z4RCIFIu70W5IhDSRW3AHtlDSbbjYPoVCQUtz6OS
	 pNwj77C0179xHrPKve6asVHkivqpPK/l+hHirM0j6/Q2VD+LuT1Cgq43ml7flBbJLd
	 kbQgESzoabUIR7GVPg/9RXLY43NleZe+JkyzfSe8Dejkdv4DBFd+Vvf8DWi8VcZz/I
	 6d/rJhburgGMw==
Date: Wed, 2 Dec 2026 09:36:19 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-kernel@vger.kernel.org, Eric Curtin <eric.curtin@docker.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org, 
	=?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, =?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Muchun Song <muchun.song@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Sabrina Dubroca <sd@queasysnail.net>, 
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Richard Cochran <richardcochran@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, Russell King <linux@armlinux.org.uk>, 
	Samuel Holland <samuel.holland@sifive.com>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>, Gary Yang <gary.yang@cixtech.com>, 
	Fugang Duan <fugang.duan@cixtech.com>, 
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jacky Huang <ychuang3@nuvoton.com>, 
	Shan-Chun Hung <schung@nuvoton.com>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Magnus Damm <magnus.damm@gmail.com>, Heiko Stuebner <heiko@sntech.de>, Guo Ren <guoren@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, linux-security-module@vger.kernel.org, netdev@vger.kernel.org, 
	intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, rust-for-linux@vger.kernel.org, sophgo@lists.linux.dev, 
	x86@kernel.org, linux-coco@lists.linux.dev, kvm@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org, 
	llvm@lists.linux.dev, linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linaro-mm-sig@lists.linaro.org
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
Message-ID: <aw_jWZ_swp33wzh7@gremlin>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202032044.1705331-1-ericcurtin17@gmail.com>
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Obviously NAK to this, and everything you're doing. Stop.

On Wed, Dec 02, 2026 at 03:17:36AM +0000, Eric Curtin wrote:
> From: Eric Curtin <eric.curtin@docker.com>
> The patches here convert RDMA drivers. They apply on top of the core series
> [1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independent

The 'core series' is you taking somebody's previously submitted work, feeding it
into an LLM and putting your name on it.

> of each other. Patches authored by Ryan Roberts come from his v1 [2],
> updated for v7.4-rc5. The full tree is at:
>   https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2
>
> Testing: allmodconfig with the option enabled builds cleanly on arm64
> with all of these applied, and the defconfig kernel boots to userspace
> with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
> this series is not otherwise exercised on hardware.
>
> Tool use: these conversions were prepared with an LLM coding assistant
> (opencode with Claude Sonnet), driven by build errors and followed by an

Sonnet... *shakes head*.

> automated review pass. I have not hand-audited every patch, so please
> review with that in mind and tell me where you would prefer a different
> approach for your subsystem.

"Please donate your actual human time to stuff I got an LLM to do and do not
understand."

>
>  .clang-format                                 |    807 +

<... 12 MiB of text ...>

Sigh.

Please stop with this, you clearly haven't a clue what you're doing and we're
not interested in your faulty AI slop, thanks.

--
Cheers, Lorenzo

