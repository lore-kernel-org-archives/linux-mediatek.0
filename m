Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2250606A336
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 18:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bx5FEOY5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6p9dVRT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XovJvOq9sIL4GU1sRuZaGlBC3bcWT9fIWeb4+agisVA=; b=bx5FEOY5ct6HOl
	yuJOkxhtMKwYg5dloKTpoxsVeGCgQiUryEurS6E19SxBD0Ba5lj4lDyVfe+DOOceAMvvnzJJHOG68
	wKOlEf/35WpN59+PIY5oanECbXH5fesd7c+WFldX+3u1AjAn9F4wD6TDa/0L0xLcq31TvOZiEuZqZ
	Je6cROd/4rmdSR3UqAZEvRFHQCejUzVITZmJHbj/TEMRUoyf8KX3rI4cERGb8OwZcekhf2s3VtG7/
	uPS73PH93I7kCO62VT2wd0EbWt1zcWhw31bqLuNiONt4piG0K+kcRIIc/HmyM69BMofrMReRp/NEA
	DWuOlm+qeaWDcAnU3vOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4vI-0000000BJrY-2P1Q;
	Tue, 22 Dec 2026 18:49:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4vH-0000000BJqz-27rW;
	Tue, 22 Dec 2026 18:49:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9F26461203;
	Tue, 22 Dec 2026 18:49:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E94BA1F000D9;
	Tue, 22 Dec 2026 18:49:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797965358;
	bh=XovJvOq9sIL4GU1sRuZaGlBC3bcWT9fIWeb4+agisVA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=O6p9dVRTuhk8qd4qy8QLaK027POMHEdR6lxXKFF+Ktm/oLh5NnV3KajyfEjuCZCOh
	 G4u5Zt1iPkUgXSxBWJpzj7IBpdMQQzVwe0lnw9TI6H5Xr6DkUG+fFecJgi3Q/7TGLb
	 9MFS/QOaUfwoTlIMYLTIud9yu/Kq+GifDivBY1LnfVMjd2yJeLnlM2XNDiZSdxwwzv
	 0HtZR/m95ZRFFhOdtZkkCcUzGdaqvtwQpjkAelvZZUASSMtCOI0oVLLy2XI40AIbIO
	 rMidGZjgt0kMhQGmzgj+U7QAMjsRV+cnmn6jOc3IqeOrkVrp2hPTJpa/QQv/Ex8GOt
	 /riQss4Qzu/Cw==
Date: Tue, 22 Dec 2026 10:49:17 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lorenzo Bianconi
 <lorenzo@kernel.org>, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v3 0/2] net: airoha: npu: add OPP table
Message-ID: <20261222104917.0fe02059@kernel.org>
In-Reply-To: <20261222153711.369425-1-ansuelsmth@gmail.com>
References: <20261222153711.369425-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 16:37:07 +0100 Christian Marangi wrote:
> The NPU can scale to different operating state from idle to normal to
> turbo. Attach a passive devfreq that will scale the NPU frequency with the
> CPU with the use of OPP table and opp-required properties.

net-next is closed
limit of outstanding patches is 15
-- 
pw-bot: defer

