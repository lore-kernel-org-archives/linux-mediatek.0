Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B59F606A31A
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 15:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q41zEMTC;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=i0HDaIFm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+Zn++mrrq91JvSeYzaGTyY6PksngOCof8ydp2fgFTyk=; b=Q41zEMTCkWWLG2
	LuFN0+uewjZsXf7NXjP2PvfT6q2ctaWdOGyfS/2DRqiQ3T/RNklW4lfOV8GLX6FPxb95bVHhiDojh
	5tu+FZb1Spsnp8saULLFXljLw6QYRLXTYV/UHNLgsnahle7JI2NjIMspE9KYdxMhuLkZPPWbGeuzp
	QBmjCy9A3r3L/Qi8B4dHZyPdOp1cj1hqLGnmxc4PVJk0MlEwEEm24ZKEdTsBvLvlUKqfNdURvV+c6
	ywfBZhUpdJJBZf1V6DGpFVGjPZhLTuO5VOMq2ERY9Pz1GxTckgI7AT/RMqi/agFPGduU1dJAM+qZc
	psyrlnGxRCH0GxCGM4Uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPgm-00000008Wag-1Ros;
	Tue, 01 Dec 2026 15:22:42 +0000
Received: from mail-106121.protonmail.ch ([79.135.106.121])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPga-00000008WWw-36nG
	for linux-mediatek@lists.infradead.org;
	Tue, 01 Dec 2026 15:22:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796138543; x=1796397743;
	bh=+Zn++mrrq91JvSeYzaGTyY6PksngOCof8ydp2fgFTyk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=i0HDaIFm5z44m+e2l7tvco6nALQMs88985PfD+V4vwVW5aeuJrCPPuOOiPYem547D
	 9UHBZ+k5p4DbAuLw5kvoQL5rDam9KZZJnHB2eY4S94cK9yn4RCaSvldcgcNF4xtg76
	 iJe0bviiTqnMb8TKDKPR7mJSdcV8z4meBPMQiAtS6n9OA4xhkR3383H7patx6mWoi2
	 dPw5rzhgUpcZgLu7aJ/VevwFMmkiuGJ11SDTQFV3PZ3qOItE2vewQIpcPhqiM5GpmO
	 y8Pn9XB/YQxYZYHGwzMqPTlM+J/Rhbb8rgtVxNlatfrpVPDjDzZlA67I1FtDxVqT0N
	 OVU5YM42T+p/A==
Date: Tue, 01 Dec 2026 15:22:18 +0000
To: Jason-JH Lin <jason-jh.lin@mediatek.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Matthias Brugger <matthias.bgg@gmail.com>, Project_Global_Chrome_Upstream_Group@mediatek.com, Jassi Brar <jassisinghbrar@gmail.com>, linux-kernel@vger.kernel.org, Zi-Hao Huang <zi-hao.huang@mediatek.com>, Olivia Wen <olivia.wen@mediatek.com>, Paul-PL Chen <paul-pl.chen@mediatek.com>, linux-mediatek@lists.infradead.org, stable@vger.kernel.org, Chen-yu Tsai <wenst@chromium.org>, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/1] soc: mediatek: mtk-cmdq: Fold the PA low half in write_pa helpers
Message-ID: <hwOiSB3BdSJBZKrhT0G5pSjdztGu_UV8Oc-Klj2MGbY0P7lK1rnl_SRYPbX2qe_Xdhcrm7JOW1haqXfae21RpSqSgPkph_0fipl-AsMjnZ8=@protonmail.com>
In-Reply-To: <20261201112523.643035-1-jason-jh.lin@mediatek.com>
References: <20261201112523.643035-1-jason-jh.lin@mediatek.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 48b63bd819e16d072e039aa0fb3d798114ce2a05
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_072228_933311_65A13ACC 
X-CRM114-Status: UNSURE (   9.24  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Tuesday, December 1st, 2026 at 1:25 PM, Jason-JH Lin <jason-jh.lin@media=
tek.com> wrote:

> From: Jason-jh Lin <jason-jh.lin@mediatek.com>
>=20
> cmdq_pkt_write_pa() and cmdq_pkt_write_mask_pa() build the WRITE_S
> target address as SPR << 16 | (arg & ~BIT(1)), but only load the SPR
> with CMDQ_ADDR_HIGH(pa_base) and pass only the register offset as the
> WRITE_S argument. When pa_base is not 64K aligned, its low 16 bits are
> lost and the write lands at (pa_base & ~0xffff) + offset, while the
> packet still runs to EOC without error.
>=20
> Fold pa_base + offset into both halves, so the SPR gets
> CMDQ_ADDR_HIGH(pa_base + offset) and the WRITE_S argument gets
> CMDQ_ADDR_LOW(pa_base + offset).
>=20
> Fixes: 40dc5bbad63b ("soc: mediatek: mtk-cmdq: Extend cmdq_pkt_write API =
for SoCs without subsys ID")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason-jh Lin <jason-jh.lin@mediatek.com>
> ---

Reviewed-by: Roman Vivchar <rva333@protonmail.com>

Best regards,
Roman

