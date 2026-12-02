Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF62606A32C
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 14:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eoFGc0Ig;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L749KHoS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K8gWjOHAJgKmos0r3nUQYaw7/zsEMthr5GdvdDiGaEg=; b=eoFGc0Ig8Gt3pc7XJ5joir+tWc
	CCenISF9c23JOWo03DJ45vAvFO/VE3mZfXtJU8d5H1omxjIckS178TOkNlNtwCAFL/cEjXGiay+1Q
	ALb+Qt6z2wl0xXSRfdIff+gcu4YU4B7/0XpsmnHnDp7rAo8HT5/OVopZmVlBsmA1uldmHH5PCCaJG
	94OrivEpwbsxI8oEdjYb5AL8lEtaFn9+RWgGAMu34TWgi2Lpqu0nkkjhDdB9OKA60I8uuNbqegR8W
	YgeZ2OSdoZ97qQ+1HmUn8jLwPkp8l+ue+Jzejtz1px9btrvn7eCPuAoTNDNAfMyaC3giJAqhGw93Z
	hTh37+mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlCO-0000000BjTx-2CFp;
	Wed, 02 Dec 2026 14:20:44 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlCM-0000000BjSe-2VV3;
	Wed, 02 Dec 2026 14:20:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5662244118;
	Wed,  2 Dec 2026 14:20:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EA821F0089F;
	Wed,  2 Dec 2026 14:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221242;
	bh=K8gWjOHAJgKmos0r3nUQYaw7/zsEMthr5GdvdDiGaEg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L749KHoSNefoHp3zNzAIRUxUkKQIHDYMfWz+BQREqNkyUuAIvLM+VAJX0zzpXAaOF
	 pK8YoP+jHBmwcQeaXPAeI0sFSHefEYjgToS8BrHHPMJEoSwpX38CgPCBmsTaEJ4J0k
	 qfW7XOrI7jV4mB5hlLnGNJ/K+P9A7txFD+HD6hX+34hSRi4FDRpgKXKSp+aTcOUHwA
	 j6GT6T/7o5plAZ/6Vp0htBLKbHPsygrsn9wNwvdZw2/roMM6+oEABk+eRALlo/seFH
	 sK0jCYDR3onXcAUEFl84g9FKCDhTki3KR0M2q0XpPQSWpIO/2CZTh770ppngji2wmM
	 s4JuVcyM9TUnw==
Date: Wed, 2 Dec 2026 14:20:20 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Eric Curtin <eric.curtin@docker.com>
Cc: Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org, 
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
Message-ID: <axAo7QTXweUmrJry@gremlin>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
 <aw_jWZ_swp33wzh7@gremlin>
 <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nacked-by: Lorenzo Stoakes <ljs@kernel.org>

--
Cheers, Lorenzo

