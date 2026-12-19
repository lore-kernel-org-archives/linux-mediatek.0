Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408B7606A32F
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 15:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JfxeKkSK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UD+StBPh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Type:MIME-Version:References:Message-ID:Subject:To:From:Date:Reply-To
	:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M65ka9bD7jjdZs7wUMiBgFB4/Y1o0K9lOECBeSiyEPA=; b=JfxeKkSK4mWGQIp16HQ1uDRBbN
	LnPVn/54LXkRjEMAFLUiCfr1BpWE653l4TNJwQmNi2NMqfclr6bmCQB96r0+VY8o7EmkYXHKXEsXh
	cHTuy6t10ShEKDcGCuV/nmIss65C0fs0E1DBonAlWEN66ukYAO/bpHGsgvrw0zCbDqBdts7afLCTO
	nbE9GNfhYPWtfIbwA5ZT9YIhz00XRx31gzNmrrIzw7nN+uqUshv1r79XpNmdVmZzn/5bHJosyG8kq
	VcZ2eNMlR8YofY0WGjEhPG2gqv0QcXphnmtp9MBEyoXGKkC39xmt6SsN3ghpqQNCBX0g5ezIKAfaO
	Yu1Ehykg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewmw-000000054kk-3PVi;
	Sat, 19 Dec 2026 15:56:02 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewme-000000054fG-3ROg;
	Sat, 19 Dec 2026 15:55:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2DAFE6193C;
	Sat, 19 Dec 2026 15:55:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 008BC1F000D9;
	Sat, 19 Dec 2026 15:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695743;
	bh=M65ka9bD7jjdZs7wUMiBgFB4/Y1o0K9lOECBeSiyEPA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UD+StBPhiyJ1EMrd6r+7mtIseD6ZiVYHm/Sy4HI3cYem0HmHGug0KyPsaJyy/uO4S
	 FrpJp0d0ip+55X7UdCI+GKlvwvjcoH97eFTQvO2h+EuqQu/gcLONLnQmdt82Sfr6K3
	 il4YRLeeKOEnVd8RlFP7SH+klZvP/Ux6RLk94mAH34g3d2PvfLRVNhNPlrME5AC8KN
	 TE2mjLVf20lE/c3hFF+9j4Zhk12L84ubJUZWkeUgTwtB1SzQJEVbnfB+hwgQ2mrTn+
	 ZG7kQf1UDIbO4E5VDlk7Ch55J+xUoPAthjNLEUVDlLpq/fNja6wZIlyQe8Ioi3+oHs
	 8Cp9GT9BXlQUQ==
Date: Sat, 19 Dec 2026 16:55:41 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Kyrie Wu <kyrie.wu@mediatek.com>
Subject: Re: [PATCH v11 08/14] media: dt-bindings:
 mediatek,vcodec-subdev-decoder: Add MT8196
Message-ID: <20261219-funny-sturdy-jellyfish-7a759a@quoll>
References: <20261219093423.2468448-1-kyrie.wu@mediatek.com>
 <20261219093423.2468448-9-kyrie.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261219093423.2468448-9-kyrie.wu@mediatek.com>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Cc: Fan Wu <fanwu01@zju.edu.cn>, Andrew-CT Chen <andrew-ct.chen@mediatek.com>, Kees Cook <kees@kernel.org>, Yunfei Dong <yunfei.dong@mediatek.com>, Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Haoxiang Li <haoxiang_li2024@163.com>, Irui Wang <irui.wang@mediatek.com>, Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>, Benjamin Gaignard <benjamin.gaignard@collabora.com>, Chen-Yu Tsai <wenst@chromium.org>, linux-media@vger.kernel.org, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, linux-mediatek@lists.infradead.org, Matthias Brugger <matthias.bgg@gmail.com>, Tiffany Lin <tiffany.lin@mediatek.com>, Qianfeng Rong <rongqianfeng@vivo.com>, linux-arm-kernel@lists.infradead.org, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Hans Verkuil <hverkuil+cisco@kernel.org>, linux-kernel@vger.kernel.org, Tomasz Figa <tfiga@chromium.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, Ricardo Ribalda <ribalda@chromium.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Nicolas Dufresne <nicolas.dufresne@collabora.com>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 19 Dec 2026 17:34:17 +0800, Kyrie Wu wrote:
> Compared to previous ICs, the MT8196 supports a 10-bit decoder
> and has a decoding capability of 4K@120fps. It also supports
> 36-bit DRAM IOVA address and Video Power Control to optimize
> bandwidth and voltage usage.
> 
> MT8196 uses VCP to run the decoder firmware, so require mediatek,vcp
> for MT8196 and move the mediatek,scp requirement into the condition
> for the existing SoCs.
> 
> Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
> Acked-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
> ---
>  .../media/mediatek,vcodec-subdev-decoder.yaml | 57 ++++++++++++++++++-
>  1 file changed, 56 insertions(+), 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





