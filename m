Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A1E606A682
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 18:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F40jdiEu;
	dkim=pass (2048-bit key) header.d=ndufresne-ca.20260707.gappssmtp.com header.i=@ndufresne-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rdniRWE/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8tvNH/t9eqAwYcgqFWHFQXSIIgVVx/9awjVILvkAIXc=; b=F40jdiEuT+XVPi1JGwkSzI74VY
	QNp6QqtF5dnWVQRPbZryW7Wj5fzNPlwifsky81u7mzVvJhG+/rzU4Si8hwCbyJXc3gxL4EXapKhlp
	X4029iaoFgwfTVuto7KKy7Y41NnhqiTS41tqB/pdD/8Hn6itnJ0wyqzzszEFNQ/HO88NMsxR+TaM2
	c8inHJXTbUowBpWNUH5MAfdI9YXpewVke+XpI6Qc+CmENmMNN8O1vQBuFuUPc+Dx13oEvwkVq5nH7
	bBxxIRE+oJ4TLZweFyeUpi3ERHD7cwl327gYImQWoAvTxtTjJGmx5C47iyu3/ugrpPLadBjaz/aF7
	B3RBS3/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYp7e-0000000CYH0-3PGu;
	Wed, 02 Dec 2026 18:32:06 +0000
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYp7a-0000000CYEe-3zJN
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 18:32:05 +0000
Received: by mail-qt1-x832.google.com with SMTP id d75a77b69052e-53644ab1f7bso113894011cf.3
        for <linux-mediatek@lists.infradead.org>; Wed, 02 Dec 2026 10:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ndufresne-ca.20260707.gappssmtp.com; s=20260707; t=1796236319; x=1796841119; darn=lists.infradead.org;
        h=mime-version:user-agent:content-type:autocrypt:references
         :in-reply-to:date:cc:to:from:subject:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8tvNH/t9eqAwYcgqFWHFQXSIIgVVx/9awjVILvkAIXc=;
        b=rdniRWE/rIkhF31TjgGj7hjnEXkmncaApMlTXu+0xvYWdANs21RCggTRi3V5Qh9AcK
         sF85XcYSO/qmPqJx7KT28DKNFNvR0RA9DuFJVflp/tumULpaTuCMCmNlkpZkuUF9pmQ6
         MQssQUK0APBmjm7EurwGxROKjcZX1UyEFA9YjsBZFLruxfHbKpkWsnSTORkThUFBeZAo
         O8T1P8iy3a/7OeWPgqMRdeLbGweWe6bSLquQowztQa7ZYn2uVjJZZy4RHON3tAL7nL4Z
         S4GrZYQ9gC28MX8qPejU+Cm7JOsVCsk3SCyICuT6z0rIqzZX5jmsO429O+sPiurTwpSV
         JEJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236319; x=1796841119;
        h=mime-version:user-agent:content-type:autocrypt:references
         :in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8tvNH/t9eqAwYcgqFWHFQXSIIgVVx/9awjVILvkAIXc=;
        b=utWRxqzF6NyEdim8u5slfk9pCMrMgMuP8scxh/m1TfnBA2IoAAIn000gQrx8cutUSp
         gcpBt2lqbqBBXyjtLj3NVvBF1KX7TB8/kt8Ol+Iseqq14/iuiI2B0IVsMzd/nopeqar/
         0BEDMydd8xORKb0Sf8zqqWuLZCpZnRuiE/lzsmQxnEIlaGPF1hzzpaWh0mt1ZGqCW9RP
         YT373kc+U6FQYyzdL/bNr/eT34j5eV87o2l1xmgLI4sc7k1p2xM38Zg51L6z8eG2lYNJ
         4WHYErTp3HBi/Tz+UMDnPI7E0lBhdzEjkzQRnMVG8H08eh5k1ZnVIQONhxHvGBKm9TOw
         jX+g==
X-Forwarded-Encrypted: i=1; AL+hErHWNGCH7TTqLm5cyaS1GcKhvQ8w4Gq3+H0qieuQ9+wcN1E11buNJdolV4Ik0OTzTilzN52YLGLBE8AHsuLXxw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/tSybY+SykY72//+IH4ORDiO+0NofflE/6ptviq6a8ctDTnHUz
	HR+daAOCfvEwp/SQOldGdpIqjqIcxKaEgWblOTkbtiSyFX9RQivAakae6l4X+wsybtw=
X-Gm-Gg: AZFdTZfsdiwQbZTU0ZMRR41hQKQKFMzmIpdA2u81zLLADF6S0C5YKe1i1b12+9M14r6
	qRo5s7SsyX6DmUSfg5KsOLSIL5SDEY+gBwhvjbz+VHWYE0mFuOsJh1Nj7h5yQvHWUxynBEo3+k3
	Ujvxy3QGnij+/8pu6fQKPaD6dSDeX2Sm7M4ofk3dspzi+BRbkZbAway3JeCTYniIzhF0fOfAiDd
	5P8ssU6TyzDQbEwM/8LfJw/cvp9Vhp2zwN1fV0H7n0PahVFdlG2KHnyz7g4jCArBtCxADG0trjZ
	kw42O6vfRHKo+c4t5qyyVGvmNLR4Ky95U3niIVOWyi1dS+HJbsdj6u7dVivEnQdvuX+lu4S/Pcl
	9dgCB0OfVV3If7GONH/uKNdUkGdwIOu/8RGzHulmZ+8Jpf3WtJi0KnLFJTmc4uLVupYJ8OPUjKO
	/SKQw1K+YV2hAH8xrFASUhViOQnD8wyIFRVz2Qd0Icn7p51IgSlUV5SOinmZLz5+U8CgkZSv9P0
	6WTUEo1bA8ZwDxAqXsUjpWJ2IINV9qZ27SJlLQ9Zni43fCAlp8lNdor01pfMSSWmF68wWx0+EDp
	2Vfg2E5hED7nu0M3Ugw4WfJkZeT+FtYUF+AXt2qKI7maxhiS4xFdxowaSV7hHHLuB7vYujjYMds
	8
X-Received: by 2002:a05:622a:903:b0:533:33c6:e635 with SMTP id d75a77b69052e-55d7690fe9bmr799202621cf.8.1796236318928;
        Wed, 02 Dec 2026 10:31:58 -0800 (PST)
Received: from ?IPv6:2606:6d00:11:8ec9::c41? ([2606:6d00:11:8ec9::c41])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a017cfb46sm2119995085a.28.2026.12.02.10.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:31:57 -0800 (PST)
Message-ID: <1b072a36e8c23d344b1570fbc6af7b1f77f206a3.camel@ndufresne.ca>
Subject: Re: [PATCH v4] media: mediatek: vcodec: Validate source buffer
 vaddr in buf_prepare
From: Nicolas Dufresne <nicolas@ndufresne.ca>
To: Fei Shao <fshao@chromium.org>, Mauro Carvalho Chehab
 <mchehab@kernel.org>,  AngeloGioacchino Del Regno
 <angelogioacchino.delregno@collabora.com>, Hans Verkuil
 <hverkuil@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, Yunfei Dong
	 <yunfei.dong@mediatek.com>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Date: Wed, 02 Dec 2026 13:31:56 -0500
In-Reply-To: <20261130-vcodec-null-va-v4-1-7a488076979f@chromium.org>
References: <20261130-vcodec-null-va-v4-1-7a488076979f@chromium.org>
Autocrypt: addr=nicolas@ndufresne.ca; prefer-encrypt=mutual;
 keydata=mDMEaCN2ixYJKwYBBAHaRw8BAQdAM0EHepTful3JOIzcPv6ekHOenE1u0vDG1gdHFrChD
 /e0J05pY29sYXMgRHVmcmVzbmUgPG5pY29sYXNAbmR1ZnJlc25lLmNhPoicBBMWCgBEAhsDBQsJCA
 cCAiICBhUKCQgLAgQWAgMBAh4HAheABQkJZfd1FiEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrjo
 CGQEACgkQ2UGUUSlgcvQlQwD/RjpU1SZYcKG6pnfnQ8ivgtTkGDRUJ8gP3fK7+XUjRNIA/iXfhXMN
 abIWxO2oCXKf3TdD7aQ4070KO6zSxIcxgNQFtDFOaWNvbGFzIER1ZnJlc25lIDxuaWNvbGFzLmR1Z
 nJlc25lQGNvbGxhYm9yYS5jb20+iJkEExYKAEECGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4
 AWIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaCyyxgUJCWX3dQAKCRDZQZRRKWBy9ARJAP96pFmLffZ
 smBUpkyVBfFAf+zq6BJt769R0al3kHvUKdgD9G7KAHuioxD2v6SX7idpIazjzx8b8rfzwTWyOQWHC
 AAS0LU5pY29sYXMgRHVmcmVzbmUgPG5pY29sYXMuZHVmcmVzbmVAZ21haWwuY29tPoiZBBMWCgBBF
 iEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrGYCGwMFCQll93UFCwkIBwICIgIGFQoJCAsCBBYCAw
 ECHgcCF4AACgkQ2UGUUSlgcvRObgD/YnQjfi4+L8f4fI7p1pPMTwRTcaRdy6aqkKEmKsCArzQBAK8
 bRLv9QjuqsE6oQZra/RB4widZPvphs78H0P6NmpIJ
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-4qGv+kazTThNGfAcnbzK"
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_103203_784917_056FDB8B 
X-CRM114-Status: GOOD (  20.98  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--=-4qGv+kazTThNGfAcnbzK
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lundi 30 novembre 2026 =C3=A0 13:57 +0800, Fei Shao a =C3=A9crit=C2=A0:
> If an OUTPUT buffer has no kernel mapping, vb2_plane_vaddr() returns
> NULL. Both the stateful and stateless decoder workers only peek the
> source buffer and finish the m2m job without returning it, so the buffer
> stays at the head of the ready list and the same job is scheduled again.
> In the stateless decoder, the media request is also never completed; in
> the stateful decoder, vb2ops_vdec_stateful_buf_queue() also passes the
> source address to vdec_if_decode() without a NULL check.
>=20
> Add a vb2_plane_vaddr() NULL check for OUTPUT buffers in the shared
> vb2ops_vdec_buf_prepare() instead, then remove the late checks from both
> workers. Unmappable buffers are rejected before entering the queue, and
> userspace gets immediate feedback.
>=20
> Fixes: 590577a4e525 ("[media] vcodec: mediatek: Add Mediatek V4L2 Video D=
ecoder Driver")
> Fixes: 7b182b8d9c85 ("media: mediatek: vcodec: Refactor get and put captu=
re buffer flow")
> Signed-off-by: Fei Shao <fshao@chromium.org>

Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>

> ---
> Changes in v4:
> - Return -EINVAL instead of -EFAULT to match the V4L2 spec:
>   https://www.kernel.org/doc/html//latest/userspace-api/media/v4l/vidioc-=
prepare-buf.html#return-value
> - Split the OUTPUT check and CAPTURE payload setup into two separate if
>   statements using V4L2_TYPE_IS_OUTPUT() and V4L2_TYPE_IS_CAPTURE().
> - Link to v3: https://lore.kernel.org/all/20261127-vcodec-null-va-v3-1-e2=
4521086062@chromium.org/
>=20
> Changes in v3:
> - Consolidate into a single patch.
>   Validate OUTPUT buffer in shared vb2ops_vdec_buf_prepare() and drop
>   the late checks from both workers per suggestion in v2.
> - Link to v2: https://lore.kernel.org/all/20261023075642.3671805-1-fshao@=
chromium.org/
>=20
> Changes in v2:
> - Call media_request_manual_complete() instead of
>   mtk_vdec_stateless_cap_to_disp() to avoid dequeuing a capture buffer
>   that may be in use by the core workqueue on MediaTek LAT platforms.
> - Link to v1: https://lore.kernel.org/all/20261019060825.4163770-1-fshao@=
chromium.org/
> ---
>  drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c    | 7 +=
+++++-
>  .../platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateful.c     | 6 -=
-----
>  .../platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c    | 6 -=
-----
>  3 files changed, 6 insertions(+), 13 deletions(-)
>=20
> diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_de=
c.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
> index d76e891f784b..45cc73f7bb20 100644
> --- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
> +++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
> @@ -811,7 +811,12 @@ int vb2ops_vdec_buf_prepare(struct vb2_buffer *vb)
>  =09=09=09=09=09  i, vb2_plane_size(vb, i), q_data->sizeimage[i]);
>  =09=09=09return -EINVAL;
>  =09=09}
> -=09=09if (!V4L2_TYPE_IS_OUTPUT(vb->type))
> +=09=09if (V4L2_TYPE_IS_OUTPUT(vb->type) && !vb2_plane_vaddr(vb, i)) {
> +=09=09=09mtk_v4l2_vdec_err(ctx, "failed to get vaddr for plane %d", i);
> +=09=09=09return -EINVAL;
> +=09=09}
> +
> +=09=09if (V4L2_TYPE_IS_CAPTURE(vb->type))
>  =09=09=09vb2_set_plane_payload(vb, i, q_data->sizeimage[i]);
>  =09}
> =20
> diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_de=
c_stateful.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_de=
c_stateful.c
> index aa9bdee7a96c..fbd5791e78c1 100644
> --- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_state=
ful.c
> +++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_state=
ful.c
> @@ -347,12 +347,6 @@ static void mtk_vdec_worker(struct work_struct *work=
)
>  =09buf.va =3D vb2_plane_vaddr(&src_buf->vb2_buf, 0);
>  =09buf.dma_addr =3D vb2_dma_contig_plane_dma_addr(&src_buf->vb2_buf, 0);
>  =09buf.size =3D (size_t)src_buf->vb2_buf.planes[0].bytesused;
> -=09if (!buf.va) {
> -=09=09v4l2_m2m_job_finish(dev->m2m_dev_dec, ctx->m2m_ctx);
> -=09=09mtk_v4l2_vdec_err(ctx, "[%d] id=3D%d src_addr is NULL!!", ctx->id,
> -=09=09=09=09  src_buf->vb2_buf.index);
> -=09=09return;
> -=09}
>  =09mtk_v4l2_vdec_dbg(3, ctx, "[%d] Bitstream VA=3D%p DMA=3D%pad Size=3D%=
zx vb=3D%p",
>  =09=09=09  ctx->id, buf.va, &buf.dma_addr, buf.size, src_buf);
>  =09dst_buf->vb2_buf.timestamp =3D src_buf->vb2_buf.timestamp;
> diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_de=
c_stateless.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_d=
ec_stateless.c
> index ab1894fba0d9..3d5f9e11a49b 100644
> --- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_state=
less.c
> +++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_state=
less.c
> @@ -342,12 +342,6 @@ static void mtk_vdec_worker(struct work_struct *work=
)
>  =09bs_src->va =3D vb2_plane_vaddr(vb2_src, 0);
>  =09bs_src->dma_addr =3D vb2_dma_contig_plane_dma_addr(vb2_src, 0);
>  =09bs_src->size =3D (size_t)vb2_src->planes[0].bytesused;
> -=09if (!bs_src->va) {
> -=09=09v4l2_m2m_job_finish(dev->m2m_dev_dec, ctx->m2m_ctx);
> -=09=09mtk_v4l2_vdec_err(ctx, "[%d] id=3D%d source buffer is NULL", ctx->=
id,
> -=09=09=09=09  vb2_src->index);
> -=09=09return;
> -=09}
> =20
>  =09mtk_v4l2_vdec_dbg(3, ctx, "[%d] Bitstream VA=3D%p DMA=3D%pad Size=3D%=
zx vb=3D%p",
>  =09=09=09  ctx->id, bs_src->va, &bs_src->dma_addr, bs_src->size, vb2_src=
);
>=20
> ---
> base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
> change-id: 20261127-vcodec-null-va-cd0008e9f136

--=-4qGv+kazTThNGfAcnbzK
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaxBkHAAKCRDZQZRRKWBy
9KPeAP9RnUO8dSbJNp4LAq4m7FEpT+fuaD1Z3uHBdkwVFX8Q/AEAxjkEE+emg/vH
puNirV7ZrRet/XqBx+HEizNXYCjS9Qg=
=GPCl
-----END PGP SIGNATURE-----

--=-4qGv+kazTThNGfAcnbzK--

