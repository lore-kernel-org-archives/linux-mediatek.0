Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23DB606A686
	for <linux-mediatek@archiver.kernel.org>; Sat,  2 Jan 2027 10:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sPCECSfJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGt3UNek
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WuoCk4KgMRoIdLBLEyevRXNTuvDtGhf/8qrvaKf3GZ8=; b=sPCECSfJew7qQIksBGlUwzj5bn
	0UMSqnmK4kl6HckpIoCB0Yh5LbIMOV9gXf2o7Kt4hVj1JJYLda2RzaL67mzuRNai6yqSfNkisMdF1
	G4RCEExtRZH0qNDzubsrd91fsq0TPvU7BpZzRQT+L6whA9GMoxJ+PidJi3seZofGwsGmOGuZBjNFm
	HKKyXBVgi763y4vGIU52cDQJm8Ous6U5j9gNMfcq7joJUWMKitdQRyXgWGOiu4sJcJnI42wFQG2lJ
	OkVHJy4u8dLMhDM/p4XzTPTIu81dyzKDP9TLccGw5JknlzZyQC/Ywu+yVIX1bvDEGeqeMM3wlrqlr
	3U279xlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvvA-00000002KF1-1lMi;
	Sat, 02 Jan 2027 10:01:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvv4-00000002KCO-2kPB;
	Sat, 02 Jan 2027 10:01:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0F56960E6D;
	Sat,  2 Jan 2027 10:01:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1AA41F000CA;
	Sat,  2 Jan 2027 10:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884061;
	bh=WuoCk4KgMRoIdLBLEyevRXNTuvDtGhf/8qrvaKf3GZ8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EGt3UNekAyC1sjQIJ0yXOnxyNye3G6QQvPnctoMgE6cZRmqnw7PEH6pVfSufJ59Ag
	 bt0iKAOXeEKDk8dUBeRgt332AiYyb4YSDXS79+NkjB8BJ4K0nCsl6rsz9qnP9pAutL
	 e+v2+lO+S0o4qzJnihnJl5XS/QLWeJuFfJK4jMb1m/r8k4pJL1ugNqoiNb6trqD7nP
	 KN+cuSofOzbvxmrslUgYlaqN/Bz/WCKgqpANOTFY04kphEb1waorczC0+wSelUmw+0
	 //yoB/LiUl3M4m61eZCSFOGgQohcypbHFs3CIxaGf7Ofpg/+NgN8nGwwmZydeMkBxP
	 WvmE3IvuZHMKw==
Date: Sat, 2 Jan 2027 11:00:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Sean Wang <sean.wang@mediatek.com>, 
	linux-arm-kernel@lists.infradead.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-mediatek@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 03/10] dt-bindings: arm: mediatek: Add Volla Phone and
 Phone X
Message-ID: <20270102-orthodox-pronghorn-of-honeydew-add6fe@quoll>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
 <20261231-mt6763-initial-v1-3-5511d03af302@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261231-mt6763-initial-v1-3-5511d03af302@erikinkinen.fi>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 01 Jan 2027 01:45:55 +0200, Erik Inkinen wrote:
> The Volla Phone and the Gigaset GS290 share one ODM design. The Volla
> Phone X and the Gigaset GX290 share another.
> 
> List each Volla model first, followed by its Gigaset counterpart. Use
> the MT6763 compatible for the MT6763V on both boards.
> 
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>  Documentation/devicetree/bindings/arm/mediatek.yaml | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





