Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42788606A31D
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 04:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gaJHX4CA;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CGX7Q6mw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Eq3ZYb9D+u1bLS0c3zmoRipBNp/OtkVUp1HB8aqciws=; b=gaJHX4CAm4Tsj6
	iZzgxRKTJGxMDko+RYPl8EOt33vxYvvXniqk/Wxv+ua8rf89FVAxWSYTVRY6HNX1am0NYp+foXLWy
	v0gqeuxMwxd7UrPad0IFWAvluyfgMhyS9XBw/OZGwvIM3HcX3W+Wghwx1EI5IY5H2C/Y2HPqbnc9p
	zLXWOba4dVFf2kmIu5V1TRZI0hqM9XWHMOKfKrGxJ4k40CeNcBfyxFMdsW28N16G5g5PBSa0rgOW/
	VQv42CBekVxbv6Y4xU4q9vXjJl5Sznya4Yt4p49KQDs9aLrMLGaZMc9Zwj5QTCUTQcgggKdbKI4KW
	LtXZa5rqW+MLCRVA65DQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3Xt-0000000FhjI-0DdY;
	Thu, 17 Dec 2026 04:56:49 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3Xp-0000000FhiL-2P8M;
	Thu, 17 Dec 2026 04:56:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797483394;
	bh=HoR7JkDy02cWSYSw1mCykR4np3mZK5W16KIYHghZXug=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=CGX7Q6mwvsgksB8Wkpsqxvc7bLrYONp1tDBRfVHOziAwxywP8sk4GJfKwXERmQ8o0
	 lnPO55A73jBYDhNmooE0wz5D4kKiEidGwOS0+jDadkvQct5RO7jw9ZS5h7cLXtIB63
	 O5GRubhpQBe7ElOYd1oiz9P5wDpcAAs1TW83vceXuKflm3Zwlw4Jo0BuIUQASRGULI
	 1TQCUC9QN6euDfX5rbDlnTRvlLn+LEgmSPt0K4dKC5Cl3YeNkgh8cwKzTeQbvTLebN
	 OLFJatwrMerrPfJGQBC5/qtSDh4bZ0nXkOKKuMwR1MhAK5hGk0i/89lmxHbSzq3yjp
	 8UN3fJstvn2bw==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id AFCD817E0549;
	Thu, 17 Dec 2026 05:56:33 +0100 (CET)
Message-ID: <aec74d0f-86a8-440c-a087-4d972f9e5b47@collabora.com>
Date: Thu, 17 Dec 2026 05:56:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/7] soc: mediatek: add MMDVFS support for MT8196
To: Echo Zhang <echo.zhang@mediatek.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 MMDVFS Team <linux-mediatek@lists.infradead.org>, kyrie.wu@mediatek.com,
 ming-fan.chen@mediatek.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-clk@vger.kernel.org, llvm@lists.linux.dev
References: <20261125060037.649659-1-echo.zhang@mediatek.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261125060037.649659-1-echo.zhang@mediatek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_205645_811238_89FC3D8A 
X-CRM114-Status: GOOD (  24.46  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/25/26 07:00, Echo Zhang wrote:
> This series adds support for the MediaTek Multimedia Dynamic Voltage and
> Frequency Scaling (MMDVFS) controller on MT8196.

Nice - but this is not anything special in MediaTek SoCs (even though it's handled
internally in a different way compared to Qualcomm and the others), so this does
not belong to a SoC vendor specific driver folder :-)

> The controller provides
> virtual clocks

Are those clocks for real, though?

> for multimedia hardware blocks and coordinates their
> performance requests

Coordinates the performance requests to a firmware that is responsible for then
managing QoS internally, so that the platform provides a stable throughput for
those IPs, like the CAM, VCP, DISP (right?) and the others.

See the keywords here: "QoS", "throughput" -> that's measured in Kbps usually.

> with platform voltage resources.

Okay, that's the "V" part, but it's still a voting mechanism that is managed by FW.

> The driver
> aggregates consumer rate requests

Still, the driver is setting maximum/expected throughput for certain IPs.

> and programs the MT8196 hardware clock
> control fabric (HWCCF) voter.

HWCCF, which is a bit broken in some occasions (not for you, Echo, but a reminder
for other maintainers).

> Its VCP/MMUP backend coordinates shared
> memory and IPI communication with firmware.

This is the definition of a glorified mailbox, is it?

> 
> The series introduces the clock IDs and device tree bindings, followed by
> the common clock provider, VCP backend and MT8196 topology and voting
> data. It also adds a read-only debugfs status view and a MAINTAINERS entry.

The series, then, should introduce a way to manage IP-to-IP and IP-to-AP
bandwidth requests, so that the HWCCF - an *interconnection* fabric - does
its job in firmware to both save power and ensure stable throughput of the
SoC internal interconnections.

See the keyword here: interconnection.

Hey! This smells a lot like drivers/interconnect !!!

This also smells a lot like using generic interconnect properties in devicetree
so that all clients can set Kbps votes on the bus fabric, all in a generic
fashion: no vendor specific properties, no obscure APIs and nothing excessively
complicated - along with no vendor specific code in vendor drivers, because the
interconnect API .. well, exists, just for this ;-)

So this should introduce multiple drivers in at least two different subsystems.

I think that's enough hints for now, and should allow you to take a good
direction on how the MMDVFS support should be shaped for upstream? :-)

Cheers,
Angelo

> 
> This series depends on Xiangzhi Tang's MediaTek VCP remoteproc series,
> which provides the public VCP API used by MMDVFS:
> https://lore.kernel.org/r/20260427111446.22955-1-xiangzhi.tang@mediatek.com
> 
> Patch layout:
>    1/7: Define the MT8196 MMDVFS clock IDs used by DT consumers.
>    2/7: Document the common MMDVFS and MT8196 DT bindings.
>    3/7: Add the common driver, virtual clock provider and vote handling.
>    4/7: Add the VCP/MMUP shared-memory and IPI backend.
>    5/7: Add MT8196 topology data and HWCCF voting operations.
>    6/7: Add a read-only debugfs status view.
>    7/7: Add the MMDVFS files and contacts to MAINTAINERS.
> 
> Validation: the two MMDVFS bindings passed dt_binding_check. Each driver
> commit built cumulatively with arm64 Clang on top of the VCP dependency.
> The production changes were also ported to the MT8196 sapphire validation
> tree, retaining its older VCP API compatibility and separate internal test
> hooks. Its full package build and board boot passed. The status interface
> reported initialization with three resource controllers, seven muxes. The
> user, vote_step and force_step test completed with zero functional failures;
> 
> Echo Zhang (7):
>    dt-bindings: clock: mediatek: add MT8196 MMDVFS clock IDs
>    dt-bindings: soc: mediatek: add MMDVFS binding
>    soc: mediatek: add MMDVFS core driver
>    soc: mediatek: mmdvfs: add VCP backend
>    soc: mediatek: mmdvfs: add MT8196 support
>    soc: mediatek: mmdvfs: add read-only status debug
>    MAINTAINERS: add MediaTek MMDVFS entry
> 
>   .../soc/mediatek/mediatek,mmdvfs.yaml         |   60 +
>   .../soc/mediatek/mediatek,mt8196-mmdvfs.yaml  |   87 ++
>   MAINTAINERS                                   |   11 +
>   drivers/soc/mediatek/Kconfig                  |   19 +
>   drivers/soc/mediatek/Makefile                 |    1 +
>   drivers/soc/mediatek/mmdvfs/Makefile          |   10 +
>   drivers/soc/mediatek/mmdvfs/mmdvfs-clk.c      |  447 +++++++
>   drivers/soc/mediatek/mmdvfs/mmdvfs-core.c     |  651 ++++++++++
>   drivers/soc/mediatek/mmdvfs/mmdvfs-debug.c    |  200 +++
>   drivers/soc/mediatek/mmdvfs/mmdvfs-internal.h |  361 ++++++
>   drivers/soc/mediatek/mmdvfs/mmdvfs-mt8196.c   |  637 ++++++++++
>   drivers/soc/mediatek/mmdvfs/mmdvfs-up-priv.h  |   57 +
>   drivers/soc/mediatek/mmdvfs/mmdvfs-up.c       |  275 +++++
>   .../soc/mediatek/mmdvfs/mmdvfs-vcp-memory.h   |  104 ++
>   drivers/soc/mediatek/mmdvfs/mmdvfs-vcp.c      | 1075 +++++++++++++++++
>   .../clock/mediatek,mt8196-mmdvfs.h            |   74 ++
>   include/soc/mediatek/mmdvfs.h                 |   90 ++
>   17 files changed, 4159 insertions(+)
>   create mode 100644 Documentation/devicetree/bindings/soc/mediatek/mediatek,mmdvfs.yaml
>   create mode 100644 Documentation/devicetree/bindings/soc/mediatek/mediatek,mt8196-mmdvfs.yaml
>   create mode 100644 drivers/soc/mediatek/mmdvfs/Makefile
>   create mode 100644 drivers/soc/mediatek/mmdvfs/mmdvfs-clk.c
>   create mode 100644 drivers/soc/mediatek/mmdvfs/mmdvfs-core.c
>   create mode 100644 drivers/soc/mediatek/mmdvfs/mmdvfs-debug.c
>   create mode 100644 drivers/soc/mediatek/mmdvfs/mmdvfs-internal.h
>   create mode 100644 drivers/soc/mediatek/mmdvfs/mmdvfs-mt8196.c
>   create mode 100644 drivers/soc/mediatek/mmdvfs/mmdvfs-up-priv.h
>   create mode 100644 drivers/soc/mediatek/mmdvfs/mmdvfs-up.c
>   create mode 100644 drivers/soc/mediatek/mmdvfs/mmdvfs-vcp-memory.h
>   create mode 100644 drivers/soc/mediatek/mmdvfs/mmdvfs-vcp.c
>   create mode 100644 include/dt-bindings/clock/mediatek,mt8196-mmdvfs.h
>   create mode 100644 include/soc/mediatek/mmdvfs.h
> 


