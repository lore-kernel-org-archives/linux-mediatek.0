Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEE5606A32E
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 08:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bl7Thfb1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqICUtLp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZiPXAHjO0Der07hAQ0SLAYTvLdsr1Hr7jd9LzYR8i64=; b=bl7Thfb18tcefagYhRDqdMg6/E
	YyWJmhMTo+XRjgIdi8fq68REelPcF9cGCyuRNHTjDS7W20uMvDRjowrMlQVCbKxCfliMmT5/prrj8
	Mv6Tz8f3IyJ2rXkYTqkOBi8LqmXMpUJF5xgHsXC3BLajWzzjsZkyADtnoDEMt4ehYGoOhDucpZKVZ
	8Xk0sHS0Wl9IbpHpgXZuX+USgEd3h7YurSZSfaxUBh/IkfwnvB9s66L6mZ9kKZIZsx+9Bd/rUjIG+
	g+ES3IxUA7/bCM9z7bvNkGhQMCQ/sGzerzjOpF5Q0JCYFL3idhU4Q67oXIVk8BnORUdFo+EFsAzio
	LmD2j07Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTMp-00000001cM3-1jH6;
	Fri, 18 Dec 2026 08:31:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTMc-00000001cEx-3itq;
	Fri, 18 Dec 2026 08:30:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6D5096225B;
	Fri, 18 Dec 2026 08:30:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 435411F000D9;
	Fri, 18 Dec 2026 08:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582653;
	bh=ZiPXAHjO0Der07hAQ0SLAYTvLdsr1Hr7jd9LzYR8i64=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RqICUtLpHML3TnEBZqdgN4x42M6bpl014mqt/AdDTHDlLmryk5p/FtOrDD1yLZ7TK
	 pu+H1DYziPWmIbRz8kuXjK0gZIj3VkqB38wHOjCIIMw3jIIsQ2exuQZ0ZYD3kRJC6g
	 w10Qz3aVOHkUEzPIX3HKlzGL9b1bFo43tIGLEl4TBFoYOjgD1qOMDcozedvGcZ/kkL
	 /hxn8C8u+NkkM+XyOchg0gTwG/bGCXvQ5xRJm0OjAneJLZutN2t2cEunfpvUL/a6U4
	 NrSGtFi/sH16TBgMAtn3SI/BCkt9EXV4nNr4mIoeDlAxcAVgRNItWlYw52OdPMSCHE
	 B3zWXh6XWSSUg==
Date: Fri, 18 Dec 2026 09:30:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Conor Dooley <conor+dt@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Neill Kapron <nkapron@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Vinod Koul <vkoul@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Rob Herring <robh@kernel.org>, 
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, devicetree@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-phy@lists.infradead.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, phone-devel@vger.kernel.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v2 2/5] dt-bindings: phy: mediatek,xsphy: Add MT6983
Message-ID: <20261218-dramatic-orange-manticore-abcdc6@quoll>
References: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
 <20261213-aries-usb-v2-2-0ed499698d2f@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-aries-usb-v2-2-0ed499698d2f@yahoo.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 13 Dec 2026 22:20:48 +0530, Venkat Yadlapati wrote:
> Add the compatible of the MT6983 (Dimensity 9000) XS-PHY, which uses the
> generic mediatek,xsphy fallback.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





