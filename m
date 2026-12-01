Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C5C606A320
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 02:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I0SuGRwL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bybjAXHQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BkFaFDCGuHyBsij1WC1YWA1BC/XVpqySzq6N7GDBF+I=; b=I0SuGRwL4MfIKCpLXsTeCkaeDW
	KDf53nXsbAkqyVJgRT1kSyiXWVVcu1wKg/tU9OVc33RU3bJjb1pKCzvkMRyzzGSZSw+sbh/JW8mm2
	rha0E0GrFyqtzSFf0OL3QmO3srDp1kr9h4gXxRhJgS+TwGFIYqFcZrm2Tw3yxy7ieB1UOwIJdBuc5
	JYIo+75sGnGx4HVJecRLPhMTRsKB7gZMgRAARh3QZfFMRAnDRTh/9yudfju3vanHcGJIf61kbiyXq
	gYlnW1RzfK0wSUFiMq5DH/lO+rTXWvBWU9fr5qPKt1myNMYrxd+4UY4kIB/ZEpEhwt8oLGrnUiTaa
	djIA4Qug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDxV-00000006Mlq-1lj0;
	Tue, 01 Dec 2026 02:51:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDxQ-00000006Ml2-3bG3;
	Tue, 01 Dec 2026 02:51:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6D39440861;
	Tue,  1 Dec 2026 02:51:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 115AB1F000C1;
	Tue,  1 Dec 2026 02:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796093464;
	bh=BkFaFDCGuHyBsij1WC1YWA1BC/XVpqySzq6N7GDBF+I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bybjAXHQ92+ZQh2rWPkbdYafumU7vKGLByWDlpKbM00hqw9ynhbh9cCn+49t78w/z
	 zjj/Mxkw5b+/YO4tem5j5YYWrP7F63mH6XJdN4jcdp05fkY8eXxmE5lDLeqcUkWNQk
	 bBUcDAXS1iBg1sfXF1C/VsXx9s6ZB+89VcKRJNQ2X6QUwjtXdF/b/PI0ANvJyZ6w86
	 ftSEefpn5BlR7NduOmbX3hCU8u7M/45IJIs2GmGw+i7LKpK3fDM64rfwT3ebLwCBLH
	 0a6a5LPh5XqmNBsZpWCQFFB1PZWATyisBwVMyLuC0PBHJjyinQqr+wRQ4jHnrDYKC3
	 ETFlZSUkamjkQ==
Date: Mon, 30 Nov 2026 20:50:58 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Alexandre Mergnat <amergnat@baylibre.com>
Cc: devicetree@vger.kernel.org, Matthias Brugger <matthias.bgg@gmail.com>,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: interrupt-controller: Add MT8196 SMMU
 wrapper
Message-ID: <179609345775.4011567.8677795338767774984.robh@kernel.org>
References: <20261117-mt8196-smmu-wrapper-v1-0-229f04d9f693@baylibre.com>
 <20261117-mt8196-smmu-wrapper-v1-1-229f04d9f693@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117-mt8196-smmu-wrapper-v1-1-229f04d9f693@baylibre.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 17 Nov 2026 17:31:04 +0000, Alexandre Mergnat wrote:
> On MT8196, a MediaTek wrapper holds the integration settings of the
> multimedia SMMUv3 and merges its interrupts into one GIC line.
> 
> Describe it as an interrupt controller, in its own node next to
> the SMMU.
> 
> Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
> ---
>  .../mediatek,mt8196-smmu-wp.yaml                   | 70 ++++++++++++++++++++++
>  MAINTAINERS                                        |  6 ++
>  2 files changed, 76 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


