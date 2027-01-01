Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936A3606A31F
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 22:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bJEzd7jW;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=zhwt620z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TvbMq228nsepVQ+LyspucCbmyb924LiNlr3UvjPY47I=; b=bJEzd7jW67RkIN
	mdJzt/t+tdrl2iZhSVLoSCwEFErScHzovp+KKjZpbgsDI1mqSx7T6L5gF8uREhGawiAC7K+FgysRy
	9b2o3V//1U+yaxpwP+LVsQK/Ku0GAYI2QJ4bGCeWXCYpxFmmBbIlwUjQ/V90PTvhxZmucInaQtXbh
	A4mM9+rDVRtLsAZnj7gHxEskx7taev1yd7Wbh8EWK3QdpBYsEyzp+hDxQbH57LDGsFDAS5jwtsDMt
	i7YAwbPNSKNBb2mgVkbBREAhw6gq5dAvV2Fu6iKr7YfdXKyvLE2FeqROpMsnNO1aKCuIGrSRtU7R/
	KdUv3jjLCNH1rDd9lhBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjlAt-00000001xTA-1O54;
	Fri, 01 Jan 2027 22:32:39 +0000
Received: from mail-24417.protonmail.ch ([109.224.244.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjlAq-00000001xSS-2rHn
	for linux-mediatek@lists.infradead.org;
	Fri, 01 Jan 2027 22:32:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798842752; x=1799101952;
	bh=TvbMq228nsepVQ+LyspucCbmyb924LiNlr3UvjPY47I=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=zhwt620zBPOEuYnjz9LVGf4sjnW7TTn7DIbIMg/LbzGEMDyIZ4xKZ1ZIG/0Kyy4uc
	 jJngMrM4LPrrmXwiYtk3ZEgefAE6VqgZFMPFJ8rNeheMK7bXyDHXVyvQOVGUkIUTp5
	 vT4dwdqBFupWANIpkNtZgVng2+JbR3/okLHPn221+G2bicxWgz09Qxp1Zkjf88c1V2
	 0khgxiSDi49gYL5O4TAjWTw0cZ8FkqgrG3koX7agQJnVp86R+bITPeLc4v3Q30in8+
	 ESP9v1ILcmXF9kOZ2aSlUG7UXLrjnNZg/23V/KebFEdP0hdERR5BJcCUVL+wVgC0Xy
	 /KjfXCejeh/NQ==
Date: Fri, 01 Jan 2027 22:32:27 +0000
To: Paul Menzel <pmenzel@molgen.mpg.de>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, Ulf Hansson <ulfh@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Wenbin Mei <wenbin.mei@mediatek.com>, Pin-yen Lin <treapking@chromium.org>, linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] mmc: mtk-sd: Do not warn about expected timeouts of card detection
Message-ID: <eoW4kTsQorZJNs0RBWid6WygadNhHS9-KoSiyf8qGs14XTt3-Y11hZ-AjI9FHlENdQe_eHcU1gk-m2nPXnL16v8gLdarCnALw2coAL4JuQc=@protonmail.com>
In-Reply-To: <20270101222334.160331-1-pmenzel@molgen.mpg.de>
References: <20270101222334.160331-1-pmenzel@molgen.mpg.de>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 5a4c4be9240f4c38b401ecaf3e4deda0bcfbeaae
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_143236_870567_71DD67F2 
X-CRM114-Status: GOOD (  24.10  )
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Saturday, January 2nd, 2027 at 12:24 AM, Paul Menzel <pmenzel@molgen.mpg=
.de> wrote:

> To find out if an SDIO, SD or (e)MMC card is present, the MMC core sends
> commands which only some of these types answer. The timeouts of the
> others are expected, and the core handles them. Since
> commit 9463571b29bf ("mmc: mtk-sd: Increase the verbosity of msdc_track_c=
md_data")
> the driver warns about each of them, for example on the Acer Chromebook
> R13 (MT8173) with a working eMMC (11230000) and a working SDIO Wi-Fi
> card (11260000):
>=20
>     mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=3D52 arg=3D00000C00; =
host->error=3D0x00000002
>     mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=3D52 arg=3D80000C08; =
host->error=3D0x00000002
>     mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=3D8 arg=3D000001AA; h=
ost->error=3D0x00000002
>     mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=3D5 arg=3D00000000; h=
ost->error=3D0x00000002
>     mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=3D55 arg=3D00000000; =
host->error=3D0x00000002
>     mtk-msdc 11260000.mmc: msdc_track_cmd_data: cmd=3D52 arg=3D00000C00; =
host->error=3D0x00000002
>     mtk-msdc 11260000.mmc: msdc_track_cmd_data: cmd=3D52 arg=3D80000C08; =
host->error=3D0x00000002
>     mtk-msdc 11260000.mmc: msdc_track_cmd_data: cmd=3D8 arg=3D000001AA; h=
ost->error=3D0x00000002
>=20
> Device tree properties like `no-sdio` cannot avoid all of them. A slot
> for SDIO cards needs the CMD52 reset, and mmc_sdio_pre_init() repeats it
> and CMD8 each time it powers up the card again.
>=20
> So, do not warn if the only error is a command timeout (REQ_CMD_TMO),
> and the command is either a broadcast command with response
> (MMC_CMD_BCR), which no card has to answer, or the CMD52 of
> sdio_reset(). The type tells CMD5, CMD8 and CMD55 apart from
> MMC_SLEEP_AWAKE, MMC_SEND_EXT_CSD and the CMD55 to a selected card,
> which have the same opcodes. CRC errors, a busy controller, and timeouts
> of all other commands are still reported, and if no card can be
> initialized in the end, the MMC core says so. The debug message in
> msdc_cmd_done() still covers the expected timeouts.
>=20
> Tested on the Acer Chromebook R13: The warnings above are gone, and eMMC
> (HS400) and Wi-Fi card (SDR104) work, also after suspend. An occasional
> timeout of another CMD52, which wakes the Wi-Fi chip, is still reported:
>=20
>     mtk-msdc 11260000.mmc: msdc_track_cmd_data: cmd=3D52 arg=3D90000002; =
host->error=3D0x00000002
>=20
> Fixes: 9463571b29bf ("mmc: mtk-sd: Increase the verbosity of msdc_track_c=
md_data")

Is this really a fix and not cosmetic change?

> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
> ---
>=20
> Notes:
>     Code and commit message were written by an LLM (Claude Opus 5.6 in Cl=
aude
>     Code), which also ran the tests. The tested kernel was commit 4282ca8=
931bb8
>     with this patch, further fixes, and an out-of-tree GPU driver.
>=20
>  drivers/mmc/host/mtk-sd.c | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)
>=20
> diff --git a/drivers/mmc/host/mtk-sd.c b/drivers/mmc/host/mtk-sd.c
> index b7a45d56d897f..755dda5cbaa8e 100644
> --- a/drivers/mmc/host/mtk-sd.c
> +++ b/drivers/mmc/host/mtk-sd.c
> @@ -1345,8 +1345,28 @@ static void msdc_recheck_sdio_irq(struct msdc_host=
 *host)
>  =09}
>  }
>=20
> +/*
> + * To find out which type of card is present, the MMC core sends command=
s which
> + * only some types answer. No response to these is not an error.
> + */
> +static bool msdc_cmd_is_probe(struct mmc_command *cmd)
> +{
> +=09/* Broadcast, for example CMD5, CMD8, and CMD55 without a card addres=
s */
> +=09if (mmc_cmd_type(cmd) =3D=3D MMC_CMD_BCR)
> +=09=09return true;
> +
> +=09/* sdio_reset() reads CCCR_ABORT of function 0, and writes it with RE=
S */
> +=09return cmd->opcode =3D=3D SD_IO_RW_DIRECT &&
> +=09       (cmd->arg & GENMASK(30, 9)) =3D=3D SDIO_CCCR_ABORT << 9 &&
> +=09       (!(cmd->arg & BIT(31)) || (cmd->arg & BIT(3)));

What are these nameless BITs and GENMASK? Perhaps use #define?

Best regards,
Roman

