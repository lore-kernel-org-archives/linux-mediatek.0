Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD46606A336
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 09:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2yDqOIQV;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=jS3bWHzs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=; b=2yDqOIQVNQVR5X
	qauQWKhansIqUndxnjRTda0a75cz5CguLw4XiEOoBBxjiNN2QKx0BwPsV0RXrzMzsuFhIv5SDXq5u
	LLEhmAvRDlD6N+gqH2cAwWdf4Eepq2t+hw7mJubDzGb6Zj4cgYg+v7qtW8lpmadNPgymFgCq7B0xB
	81l5VSV23QKz9DL5is+Yv4h2qqOlVTCBQMS1V99QvgpTnhErPeobrlucZMLKYormSejkCPvXY7soV
	bVDOp511+TtaNZx7oUO4S7WARBIbNpxWk6rTtiP8pVAkDpUknjrQGguwEpKNEQU5+xoJnkkNO5Dj+
	3RbY3K2wMlj25kEkb79g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwe5-000000009T0-0B79;
	Fri, 11 Dec 2026 09:10:29 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwe0-000000009QK-2eYU
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 09:10:27 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c55d67e5a29so65867866b.3
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 01:10:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980222; cv=none;
        d=google.com; s=arc-20260327;
        b=JfOWSn+gSQIE9MZSJ5xMitVfbKGmKjDZK7PS8KshXv2y8I15X7p8eRb0bB24vZ86ie
         zo7j7oQB2UVsH4M+umAG6H1x3o4GdSagdup7mezzR6UPTIGcmOMR93zFpGCxvBuqfW9U
         K922u17DZ78Eygh/M0WlUzpRsyLUNKkeuIz1NmZM4s+uIS4hBa36QqlCLCZTE8ViXwr2
         AXC/OMQVVjm49b9JWlyObDhv6X6JSi9OiLop0t5FQrFk7fMMs7rfBSQdff7vgr9heHoh
         QEJRPleweqHjmmu2WpVKDqPOW8pvE6PrMXKcQfdZ1Zbf74EMTJYDdXH8BgfFiYzxoq2/
         i6cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        fh=yn0klhbNRvgRYU9v1t9DN1R6GzlkCvqwoN7o2Tw6F2I=;
        b=DZ2erbzZVBTB3kGcYGTpMT6qpc6/D32CmY4b0Jzg5aQx8UZLFqM2jOOJCZaezhVTS1
         Ht3B9cmJbSsUARggvCb+tUg5HHXLGKXVlT5Lk8vBzDzPJ5IhZjjQYRT2WwM6tmczvHwX
         lfJEuEeLqd2mFpbQPdratoJNxH4K5Ntp6EWpp/VtxxM0du0rXrjfLVgbfDvv0+9cU6ax
         vQODZMuZSEjO52vZymIjrtvcflJCt05Vp+3yEZZ/KNRHDDDZv6fFvULIE9Lt5ptdYY3j
         U2YbWPrioCAi98ZrgYBsHZLMuJFiiBAoQM4DwOGwRYdjgm8+Yy4ewitWrKwkkHPEN+T1
         r0Hw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796980222; x=1797585022; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=jS3bWHzs/q2/zV8+9AKGRqqu3Fp2G/LUNyasBFElu1XXQG21kyGcFZ1YbjfP+VI8kn
         AReW2caLfSNAVuRTDzn2SGJcHr3BM/xG8ORojIgnI2Ww3K4bvlxR1/y+e36YmeN1sWrn
         rkfNgm9zC9tnXjy/mfJOioB8ST+XP4QJHP/JJZATozKfC6jLqMXTQ553ftdTjLPvZCkK
         V3qV7IumPX5OL3ivsRFC+UoOIcb1UpsYQwR9O41Kf3qAAOhjpe5a3UjrPdKTuwIQQsJg
         Pyy7wwyN0vkyvV7QVZSd+F1roQ19nL7J2mMaGM5wppDKX7IPHaBk6DDkDJsmXpOibpgL
         13uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980222; x=1797585022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=bubr6cpCwgxPylejcNIhoAqF1f1DY8uTzxHYLjGjwEQSCbqjVmq7d/QBt7E50VZX2n
         LOu/pYHNcDMQ9kphhvItXBE/urHSUXzXXjFszKvAk0DxwxMWBAwmwsNAUjMY6+PTjcYS
         6gxiZqYPSGg21NgZCTZRpvd0A3wIzvVN2kJuZXZttxRh39ARIaWR6+HWMhGf4DqyL0M9
         5I/jfEV9FWFZaVaCF5UurWrgJUuvX5yn1Lb2wGNubdmky+S/15iCEXj5jCycSn1ej8AM
         4XOqAF3Szv89aNw9QSH+id6hL4a5Rmg7QIU1s2pT9jN0j6u1JSF+LnOGlNWUDpQO3+VP
         5Gng==
X-Forwarded-Encrypted: i=1; AL+hErE8u3xy+7N9t78RTYRHdoA7N7UWCAGdahJYkhHgYhgRUda7Xn1NvsoZYydMtghA9pqDjJprdBF/D3Yx7p5cJQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uG/AsRASPBOl+IOg8n2HjyI/QhPhxluopoMPa/DgelvZG1O5hTk
	xLubjbHvN3fs7XHEEU9O/vjF1RV/cet5E5s7MTQD3a9aHASg0quy/UII0WrOl8LGyhWnJQ+40I9
	Sm8cQRB3nAFwIvLLQLErgecfXvEejBvGl1wBJTrX2fg==
X-Gm-Gg: AZFdTZc2JC2Fe7GY0WEPiecM+uH5XNcBnDN1NhSorBA3NqceEpPYTMhqu10MESH2p0d
	+IT2hqzg+RxFYLb2m8h4fC0U1leUK2pj6gWAvBJlC2WccCTJph1+rrD0tp4OlZzfiE/vr9oMgQM
	VXCTFQuMtTAU3UE97OcNVU520fkHLK4PFazQfFKzvzgVw6L4z+xVdr4EoSVP6HsMU77ixbo+ome
	1BN5txve52kZ7OkimvmTy2zb7hBP2XfKlu89eqKLnng/3IOBxMGZ+ucfucZyepq0Ia0UjEDAKuc
	/0VK0nVfY+rDM4k0zL6bSCATsEk9TpPkOBKXTwZ7TEesmbNzhoPeWpkkFowPOEB91NdDX25gHeq
	fzF55aY03ShSw2xxNl52IejfODtYvP+s7tK/l4WKaGnHVjG2h5wY4aM15lt8DqTUGsf6DKKVXP0
	X4ZwGYIOxYZ5vz+Do=
X-Received: by 2002:a17:907:1ca6:b0:c55:48e6:d65e with SMTP id
 a640c23a62f3a-c55d11832d2mr117359066b.34.1796980222192; Fri, 11 Dec 2026
 01:10:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net> <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
In-Reply-To: <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 13:10:14 +0400
X-Gm-Features: Aa3M54rvlOczYqxT9M0pokKvRL9DK_2gin0uIv-Gh1W5u17n_U9v6LQKilQPzkE
Message-ID: <CAKTNdwEZMaXtS+qdG7Z=XqERJvVWcaKaCX+inXMZ2gb2TfCNwQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net: stmmac: Stop the DMA on shutdown of platform devices
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Roger Chen <roger.chen@rock-chips.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Romain Gantois <romain.gantois@bootlin.com>, Jan Petrous <jan.petrous@oss.nxp.com>, s32@nxp.com, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Emil Renner Berthing <kernel@esmil.dk>, 
	Minda Chen <minda.chen@starfivetech.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei <wefu@redhat.com>, 
	Jia Wang <wangjia@ultrarisc.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Giuseppe Cavallaro <peppe.cavallaro@st.com>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, imx@lists.linux.dev, 
	linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-sunxi@lists.linux.dev, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_011024_716819_90A7D57A 
X-CRM114-Status: GOOD (  24.43  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maxime,

On Fri, Dec 11, 2026 at 12:49=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi Alexey,
>
> On 12/10/26 09:42, Alexey Charkov wrote:
> > Close a running interface on shutdown, so that the DMA stops before
> > kexec hands its memory to the next kernel. Do it in a helper shared by
> > the platform glue drivers, as none of them but dwmac-sun8i has a
> > .shutdown callback and nothing else on the platform bus stops the
> > controller: received frames otherwise keep landing in buffers the old
> > kernel had posted, until the next kernel probes the device and resets
> > it. Leave the PCI glue drivers alone, as the PCI core clears bus
> > mastering ahead of kexec.
> >
> > Don't rely on userspace taking the interface down first, as kexec-tools
> > does by default but not with --no-ifdown, nor an initramfs loader that
> > issues the kexec syscalls itself: on an RK3576 board with the link up
> > and LAN traffic flowing, the next kernel then fails to unpack its
> > initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
> > frames sent after the handover found in its memory.
> >
> > Leave an interface armed for Wake-on-LAN alone on power-off, as closing
> > it detaches the PHY and asserts its reset, while a running DMA is
> > harmless once the power is cut.
> >
> > Hook the helper up in every platform glue driver, and call it from the
> > dwmac-sun8i shutdown callback ahead of the PHY power-down there, which
> > leaves the DMA running.
> >
> > Cc: stable@vger.kernel.org
> > Fixes: 47dd7a540b8a ("net: add support for STMicroelectronics Ethernet =
controllers.")
> > Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > Signed-off-by: Alexey Charkov <alchark@flipper.net>
>
> That's better, thanks.
>
> However I think we should split that :
>
>  - Send to -net the new helper + rockchip using it, as it's the one
>    you've tested on.
>
>  - All the other glue conversions should go to net-next in a separate
>    patch (once this one is merged in net, then net merged into net-next).
>
>    We can't test on all these and having all of that in one
>    patch will make a potential revert break RK again.

Sounds good, will do. There are also some valid suggestions from
Sashiko, so I'll resend v3 for -net with those folded in, and then
follow up with non-RK platforms separately.

Best regards,
Alexey

