Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E556606A32F
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 10:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O8bqfA4K;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gohDmPgu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jT+aK2u19V6zP/iM6mnUTstid+DCeOduBOB+EA2sLbk=; b=O8bqfA4KZI+VIWpQ00dmiFr0Rs
	oKVtHOWRSlsvC0LY5hsYj2XL+TuMXl6ZgKRDU07tMnH4cqZpjlyJunWW5t10MlHk1WZWUSJ7W+Z21
	xeGu6WwJjo5SqcanxulzgBf4y8Ob5IGRXxsNbNYxyJ4Vq0gGcv92TKibgeJH5Va3bYJay1D0WbyqG
	oMp7nlm9so3TUUQHiLKCzUIlX4rj6DjeywOSghMf3HO6kXVU9n+H9Bt91VurYp/puHrRL2LzMXfyj
	o2ypOCOE7JAx6ksN8QsTwxr7AfjXGdtm0HrG05a0nS9MWvVdCOHaz7ljolYEgAq12HP9z89IZNsMf
	LbnrkTZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEox-0000000BXly-3oH6;
	Wed, 09 Dec 2026 10:22:47 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEou-0000000BXjZ-3A3K;
	Wed, 09 Dec 2026 10:22:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id D07CC60D24;
	Wed,  9 Dec 2026 10:22:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5B6541F0092B;
	Wed,  9 Dec 2026 10:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811763;
	bh=jT+aK2u19V6zP/iM6mnUTstid+DCeOduBOB+EA2sLbk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gohDmPguMkA0aXgWJkWItxul95YG/5SdpuBQHkwROFsPvgiANEcwgcaUQlj+0B3C0
	 /USQ3LeY8nT6C0e/Nkss7/lhsxwXoIiC6p6Nm4r5TxPX1JrUAgRpXtUYsgWhwOJsMZ
	 jxtVfjD08e1xwNuiS8xVuWqzoBbW2AwRC7CKRRQb9W4IvcmmLtc3pnF7VwqJoAc1nW
	 MdALB0nkNVmkcMgTES4GKWFi+j0RX5hKhG/qKtwWYlrwUuc5IPyOBp/XltqcrRINOq
	 NzjVcdXI4Vm06tKYeS+qr3iTiNqjLKtXVas0HDV9UhgbQlx29MMJA3FPLYYS+ooBVd
	 gl7edB0vRWNzA==
Date: Wed, 9 Dec 2026 11:22:39 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Allen Pais <allen.lkml@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Arnd Bergmann <arnd@arndb.de>, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xianwei Zhao <xianwei.zhao@amlogic.com>, Frank Li <Frank.Li@kernel.org>, 
	Ludovic Desroches <ludovic.desroches@microchip.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Lars-Peter Clausen <lars@metafoo.de>, 
	Paul Cercueil <paul@crapouillou.net>, Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, Zhou Wang <wangzhou1@hisilicon.com>, 
	Longfang Liu <liulongfang@huawei.com>, Andy Shevchenko <andy@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	Sean Wang <sean.wang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Andreas =?utf-8?Q?F=C3=A4rber?= <afaerber@suse.de>, 
	Daniel Mack <daniel@zonque.org>, Haojian Zhuang <haojian.zhuang@gmail.com>, 
	Robert Jarzmik <robert.jarzmik@free.fr>, Paul Walmsley <pjw@kernel.org>, 
	Samuel Holland <samuel.holland@sifive.com>, Orson Zhai <orsonzhai@gmail.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chunyan Zhang <zhang.lyra@gmail.com>, 
	Patrice Chotard <patrice.chotard@foss.st.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Laxman Dewangan <ldewangan@nvidia.com>, 
	Jon Hunter <jonathanh@nvidia.com>, Thierry Reding <thierry.reding@kernel.org>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>, Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>, 
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, Guangshuo Li <lgs201920130244@gmail.com>, 
	Bjorn Andersson <andersson@kernel.org>, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org, linux-mips@vger.kernel.org, 
	imx@lists.linux.dev, linux-mediatek@lists.infradead.org, 
	linux-actions@lists.infradead.org, linux-arm-msm@vger.kernel.org, linux-riscv@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org
Subject: Re: [PATCH v5 01/30] dmaengine: add tasklet-backed channel BH helpers
Message-ID: <54ffd7x2xcamgi4n2iufwtvjsk76la5ll4u5k5e5lympoenvse@h7mj56m34nai>
References: <cover.1796741955.git.allen.lkml@gmail.com>
 <89d317d0b1fbdcdc7e7b8683f607e59759f09ecb.1796741955.git.allen.lkml@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <89d317d0b1fbdcdc7e7b8683f607e59759f09ecb.1796741955.git.allen.lkml@gmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 07:19:18AM -0800, Allen Pais wrote:
> DMAengine drivers commonly use a per-channel tasklet to invoke client
> callbacks. Add helpers that initialize, schedule, and kill a channel
> bottom half, with an initial tasklet-backed implementation that preserves
> the existing execution context.
> 
> Convert virt-dma to the new API and remove its private tasklet. Update all
> drivers that directly kill or override that tasklet in the same change so
> no stale users remain. While touching the completion handler, avoid forming
> a result pointer from a NULL cyclic descriptor.
> 
> This establishes a backend-independent API before changing how channel
> bottom halves are dispatched.
> 
> Signed-off-by: Allen Pais <allen.lkml@gmail.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> ---

...

>  drivers/dma/qcom/bam_dma.c                    |  4 +-

Tested-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> # bam_dma

