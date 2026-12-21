Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E06B3606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 19:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i0uC/xfV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lwny9/zP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/EOICMYzNP6qq7KemqJzRyxe6FUySt5btm0kblBAGEU=; b=i0uC/xfVPjfeaBz+XR6E5ILjj2
	6kSc/lANWGUm0t+uGCwwegeZEhnD2h4pmsjanDtCiaL3apvtuJXNn/952CZ3pcLPLfHO7ETaviDWB
	qAi4/KHJ5f1Pw9TsMEQyI0J2ivyoWxNLZnVcj14sZm5qL2tO1SIeU84EnWmI7cNmf2v9AN1vWKpsR
	MaFvdjtf5Z0fiQs1ajZSUn6BPzAQNO50dxsteEQCamgipUqeWitteqfLQClPgfuLqK4dsCyztEDy+
	tlnZIWYdmCz0tZvwAee+vi8QAJsxpYlyq7kAzcYNvsImbRyyjZmOJYdcmzEpf9Ret5rWX3BvcybJn
	pazGSEUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfj7i-0000000975o-2v2s;
	Mon, 21 Dec 2026 19:32:42 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfj7h-00000009752-1Y5C;
	Mon, 21 Dec 2026 19:32:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A2B5760F7C;
	Mon, 21 Dec 2026 19:32:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 924441F000D9;
	Mon, 21 Dec 2026 19:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881559;
	bh=/EOICMYzNP6qq7KemqJzRyxe6FUySt5btm0kblBAGEU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lwny9/zPKGOpIwKVJyyZg4DvXsNGdx0CVgoi77SFzNCpFsBCEFt+1lZ6wrsinLFtf
	 5L9FE8s2ZvuXPLLy5NFGsib9OSps6AAuK59JajfelVm3SXnmmI2nOOF7CQonz68r/E
	 Z1ct67GYQtahL4nXImtoh8upp8XdWRH1NKlRPM3Wglklab3lY4nipDLoTeblpJP0tv
	 MN2USkCuaVnn8RwAtGhntRYSxfQ5NNR/apOMhaLaAO9OotnxBcK/PwBCt3NgBFoyKL
	 mKlAoeW/YnEZ0EinIcLhvmrEbrwsyEiUA66RQlyTaDKx9efmveAOggbuE3siN4/1gj
	 QhhDWY1mq3DAg==
Date: Mon, 21 Dec 2026 19:32:33 +0000
From: Conor Dooley <conor@kernel.org>
To: Akari Tsuyukusa <akkun11.open@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ryan Brue <ryanbrue.dev@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>, Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	"open list:MEDIATEK CLOCK DRIVERS" <linux-clk@vger.kernel.org>,
	"moderated list:MEDIATEK CLOCK DRIVERS" <linux-mediatek@lists.infradead.org>,
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>,
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>,
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>
Subject: Re: [PATCH v2 18/18] dt-bindings: clock: Drop unused _NR macros from
 MediaTek headers
Message-ID: <20261221-subsystem-quail-d5dfbd08e6ab@spud>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
 <20261221134402.3672780-19-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="iBMvZS0LNRVCWyij"
Content-Disposition: inline
In-Reply-To: <20261221134402.3672780-19-akkun11.open@gmail.com>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--iBMvZS0LNRVCWyij
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--iBMvZS0LNRVCWyij
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayl+0QAKCRB4tDGHoIJi
0hEyAP0ahv+gvwT29FiiS/7A0T3DThhmuRUYOvrpzjKDmSXYlwEA1DPqqcoRM9wh
CtAsTPRGkP+073nGhl1BUarH15xsGwE=
=Cq4R
-----END PGP SIGNATURE-----

--iBMvZS0LNRVCWyij--

