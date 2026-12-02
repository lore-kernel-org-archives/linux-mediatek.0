Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98AC7606A31A
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 16:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sxAdMcUv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=D2sRgDk1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:From:To:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hxs7UYq7FL1Ns93Vx+s6eY2Ct9ExhULWdZifYFDcyHU=; b=sxAdMcUv/HuU6qxDvnX9ECDDOd
	sDt7w3zR83l/YF2GB8LaANfSGL+rBPLTFsI2653Gm4VmlgHEOreGv7LwuxFz8GSHMKuZGuhx3EPZl
	eAJl1ijHILD+qwcqYiyIN8+YVIYHA6Mo/LjxiT/osvHbFc02gEIFNRAuQud1mOynqI0zmvmrDDGsw
	NIO8AtdXqaYVC3YbsouuJ1XEwGtvu6W94noIJhBRkVoLi4tY/s55HAl2eeGVprNhz7m9rls0SlRIp
	kDMvmYGCVcjT9exu0PngGMO5eVwhMT4em0cyrzUgZRpeUWOl/O/GmdlNY4iQGR6FYLuh14uatN70H
	APK1DsBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnSf-0000000CFtf-3nvJ;
	Wed, 02 Dec 2026 16:45:43 +0000
Received: from mail-10630.protonmail.ch ([79.135.106.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnSZ-0000000CFrr-3ZEH
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 16:45:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796229921; x=1796489121;
	bh=hxs7UYq7FL1Ns93Vx+s6eY2Ct9ExhULWdZifYFDcyHU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=D2sRgDk1nTr2O9g4QxSlpJ8CQ6gV2FEgdwmzFt6mJaflgpwrUrEehwMI9eYudpXun
	 mUmPviDq02mtm5GAt33pshgkCB5HV2vl0dE5/0UUD4vsFUvsLD2XEV7tX+rftCDYl8
	 NDy5+T6dDqF/ou6lPhYrXwreiXYplL6MrTVwvMk1g7xgayu5FlHPy3KxvvjEhRo1go
	 AapAX1qif27rMBPtMO3zcRCCgDPNz4KuYvtRREBe93FJQuVg1yPcGx0c15vWaCcp+i
	 XTuBeRkE7uhARFdHsi57JOzSebfwKH7FeFeoDPp3mtUoGJPrJmPWuBCEL/4ZH0JbhC
	 1g1pAvYDIuWJw==
Date: Wed, 02 Dec 2026 16:45:13 +0000
To: Jason-JH Lin <jason-jh.lin@mediatek.com>
From: Roman Vivchar <rva333@protonmail.com>
Subject: Re: [PATCH v2] soc: mediatek: mtk-cmdq: Keep the low address in client_reg->offset
Message-ID: <OHOcNBeqt_gfai_K4MMvFlfBr9SkhkKkQrxrRHuLfVV3av4Rs4yUoiHbSiG0dLlEI6ElouiLa9kaBfkHC2uT2YR_WGIL6X9hw7SJbM2IzwM=@protonmail.com>
In-Reply-To: <20261202151352.1541964-1-jason-jh.lin@mediatek.com>
References: <20261202151352.1541964-1-jason-jh.lin@mediatek.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 1490c56bed89da8860ca53c8334c73d78176129f
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_084539_606671_5DF6810B 
X-CRM114-Status: GOOD (  30.10  )
X-Spam-Score: -2.6 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Project_Global_Chrome_Upstream_Group@mediatek.com, Zi-Hao Huang <zi-hao.huang@mediatek.com>, Jassi Brar <jassisinghbrar@gmail.com>, linux-kernel@vger.kernel.org, stable@vger.kernel.org, Olivia Wen <olivia.wen@mediatek.com>, Paul-PL Chen <paul-pl.chen@mediatek.com>, linux-mediatek@lists.infradead.org, Chen-yu Tsai <wenst@chromium.org>, Matthias Brugger <matthias.bgg@gmail.com>, linux-arm-kernel@lists.infradead.org, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Wednesday, December 2nd, 2026 at 5:14 PM, Jason-JH Lin <jason-jh.lin@med=
iatek.com> wrote:

> From: Jason-jh Lin <jason-jh.lin@mediatek.com>
>=20
> The subsys ID of a GCE client stands for bits [31:16] of its register
> address, and the write instruction carries the low 16 bits as the
> offset. cmdq_dev_get_client_reg() parses both from the DT:
> the subsys ID, and the low 16 bits into client_reg->offset, which
> clients add their register offset to before they call pkt_write().
>=20
> cmdq_pkt_write_pa() and cmdq_pkt_write_mask_pa() work the same way for
> a client without a subsys ID: pa_base replaces the subsys ID and gives
> bits [31:16], and offset gives the low 16 bits.

Nit: it might be clearer to mention that under the hood pa_base[31:16]
is loaded into an SPR and GCE uses that SPR as the high-address source
in indirect WRITE_S encoding. 'pa_base replaces the subsys ID' is a
bit incorrect, because subsys ID encoding has only 5 bits.

>=20
> But the no-subsys path of cmdq_dev_get_client_reg() leaves
> client_reg->offset at 0, so a client that passes
> client_reg->offset + reg_offset like it does with a subsys loses the low
> 16 bits of its base. When the base isn't 64K aligned, as the OVLSYS
> display components of some SoCs, the packet writes to
> (base & ~0xffff) + reg_offset and still runs to EOC without error.
>=20
> Set client_reg->offset to the low 16 bits of the base there, which is
> what the DT holds for a subsys, so that clients can use both paths the
> same way. Document pa_base and offset of the _pa helpers and of struct
> cmdq_client_reg accordingly.
>=20
> Fixes: 4bf783d8415c ("soc: mediatek: mtk-cmdq: Add pa_base parsing for ha=
rdware without subsys ID support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason-jh Lin <jason-jh.lin@mediatek.com>
> ---
> Changes in v2:
> - Drop the fold of pa_base + offset in cmdq_pkt_write_pa() and
>   cmdq_pkt_write_mask_pa(), which would break callers that already pass
>   the low 16 bits of the address in offset. Fix the cause in
>   cmdq_dev_get_client_reg() instead, so the title changes as well.
> - Drop the Reviewed-by tags of v1, as the patch is different.
>=20
> v1: https://lore.kernel.org/all/20261201112523.643035-1-jason-jh.lin@medi=
atek.com/
>=20
>  drivers/soc/mediatek/mtk-cmdq-helper.c |  7 +++++++
>  include/linux/soc/mediatek/mtk-cmdq.h  | 23 +++++++++++++++++++----
>  2 files changed, 26 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/soc/mediatek/mtk-cmdq-helper.c b/drivers/soc/mediate=
k/mtk-cmdq-helper.c
> index fb82f2a85a21..22f179b37b6b 100644
> --- a/drivers/soc/mediatek/mtk-cmdq-helper.c
> +++ b/drivers/soc/mediatek/mtk-cmdq-helper.c
> @@ -9,6 +9,7 @@
>  #include <linux/mailbox_controller.h>
>  #include <linux/of.h>
>  #include <linux/of_address.h>
> +#include <linux/wordpart.h>
>  #include <linux/soc/mediatek/mtk-cmdq.h>
>=20
>  #define CMDQ_WRITE_ENABLE_MASK=09BIT(0)
> @@ -104,6 +105,12 @@ int cmdq_dev_get_client_reg(struct device *dev,
>  =09=09client_reg->pkt_write =3D cmdq_pkt_write_pa;
>  =09=09client_reg->pkt_write_mask =3D cmdq_pkt_write_mask_pa;
>=20
> +=09=09/*
> +=09=09 * Keep the low 16 bits of the base, as the DT does for a
> +=09=09 * subsys, because the base isn't always 64K aligned.
> +=09=09 */
> +=09=09client_reg->offset =3D lower_16_bits(res.start);
> +
>  =09=09return 0;
>  =09}
>=20
> diff --git a/include/linux/soc/mediatek/mtk-cmdq.h b/include/linux/soc/me=
diatek/mtk-cmdq.h
> index 03bb85462566..73024fd705bc 100644
> --- a/include/linux/soc/mediatek/mtk-cmdq.h
> +++ b/include/linux/soc/mediatek/mtk-cmdq.h
> @@ -52,6 +52,17 @@ struct cmdq_operand {
>  =09};
>  };
>=20
> +/**
> + * struct cmdq_client_reg - GCE client register information from the DT
> + * @subsys:=09the CMDQ sub system code, CMDQ_SUBSYS_INVALID if there is =
none
> + * @pa_base:=09the physical address of the client registers, only its bi=
ts [31:16]
> + *=09=09are used, as the subsys ID stands for them

I'd also briefly mention that pa_base applies only to GCEv2* and v3.
Legacy (used in mt65xx and early mt81xx) have no PA writes at all.

* - I believe that mt6595 is GCEv2, which has PA write in the hardware.
Feel free to correct me if it's only GCEv3, since I'm familiar only with
the latter.

> + * @offset:=09the low 16 bits of @pa_base. Add the register offset to it=
 to
> + *=09=09get the offset argument of @pkt_write and @pkt_write_mask
> + * @size:=09the size of the client registers
> + * @pkt_write:=09cmdq_pkt_write_subsys() or cmdq_pkt_write_pa()
> + * @pkt_write_mask: cmdq_pkt_write_mask_subsys() or cmdq_pkt_write_mask_=
pa()
> + */
>  struct cmdq_client_reg {
>  =09u8 subsys;
>  =09phys_addr_t pa_base;
> @@ -139,8 +150,10 @@ int cmdq_pkt_write(struct cmdq_pkt *pkt, u8 subsys, =
u16 offset, u32 value);
>   * cmdq_pkt_write_pa() - append write command to the CMDQ packet with pa=
_base
>   * @pkt:=09the CMDQ packet
>   * @subsys:=09unused parameter
> - * @pa_base:=09the physical address base of the hardware register
> - * @offset:=09register offset from CMDQ sub system
> + * @pa_base:=09the physical address of the hardware register, only its b=
its
> + *=09=09[31:16] are used, as the subsys ID stands for them

Nit: this is a bit hard to read. Maybe reword it to make the high/low
16-bit split explicit? For example: 'the physical address of the hardware
register, only bits [31:16] are used, while bits [15:0] must be supplied
in @offset'. This also applies to the change below.

> + * @offset:=09the low 16 bits of the register address, as for the subsys
> + *=09=09variant
>   * @value:=09the specified target register value
>   *
>   * Return: 0 for success; else the error code is returned
> @@ -178,8 +191,10 @@ int cmdq_pkt_write_mask(struct cmdq_pkt *pkt, u8 sub=
sys,
>   * cmdq_pkt_write_mask_pa() - append write command with mask to the CMDQ=
 packet with pa
>   * @pkt:=09the CMDQ packet
>   * @subsys:=09unused parameter
> - * @pa_base:=09the physical address base of the hardware register
> - * @offset:=09register offset from CMDQ sub system
> + * @pa_base:=09the physical address of the hardware register, only its b=
its
> + *=09=09[31:16] are used, as the subsys ID stands for them
> + * @offset:=09the low 16 bits of the register address, as for the subsys
> + *=09=09variant
>   * @value:=09the specified target register value
>   * @mask:=09the specified target register mask
>   *

Other than these doc nits, this looks fine to me.

Reviewed-by: Roman Vivchar <rva333@protonmail.com>

Best regards,
Roman

