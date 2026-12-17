Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C2B606A323
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 22:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G51mngVj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jr9gP2i6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tEanl2MnxrBK4/y6jAU4TRQaJ3JdkL9E9dvJJq1eGgc=; b=G51mngVj++KLNl6IXoEArr5ief
	9Ce8vWTb1qBS3bWbLrpwF3XIQwJ05tMgjKQgW6UajLQEohDO6WXyiNHRXn5WKG45A3gKzag9P5wde
	r6Gbc33/Ode/MloFvd6vxPXaisRrk03cKlG2bQSJTgSxb5v0GA1YwQNYpDz4KK359ysL70tBFnk1o
	lTVeiNPDMXdGej7XdGPyCeKsqjN2RA3Uh53FHTbDLiEpwJ/ZktJ8LmufuaHYvxFjW0uu78hlEKdsR
	0tr6T7+Pmk3H/PAI6Y0q7gaN5ptWufT+0bFNIehRntuKbUNflwtPgQLZrHbschHZ3NyN7AsqdliQL
	+f0SffIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK9s-00000000fFT-24dE;
	Thu, 17 Dec 2026 22:41:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK9q-00000000fEh-06Xd
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 22:41:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 65CF442A75;
	Thu, 17 Dec 2026 22:41:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 184711F000D9;
	Thu, 17 Dec 2026 22:41:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547265;
	bh=tEanl2MnxrBK4/y6jAU4TRQaJ3JdkL9E9dvJJq1eGgc=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=jr9gP2i6IWFkG5wg153c1ytvYmmPzFICoYOyfN/bbSKvS/i9njw9+Px4pVUOzigtn
	 4IQrqi8afyGThAOdZVClO/TFxayKQUwEJFmjvZFfp6CmCL2JwJJxyMImDtgT3K4Pna
	 xAj4wYdZXCt0l234jN56vNcpeGrlqfimWBEimdfJN3kFlr309w90UQKqk9LPHbz1zL
	 nhYUcKkilnUA4BScWNlgjk5TEP8IcUcTdArzs0bL98+dp784HYLrQrl1N5swbQkl06
	 zkmKcTyBZp+HktnPfmXNLbB9yIcSRYFLg/yqEcnBNoFYWN4e3BJYXK3gDHGMdQjPXe
	 nQ5FEPBaHVHvA==
Date: Thu, 17 Dec 2026 16:41:03 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org, linux-mediatek@lists.infradead.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] PCI: mediatek-gen3: Fix inverted max-link-speed
 comparison
Message-ID: <20261217224103.GA2783223@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211014906.2957119-1-yyh94306@gmail.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 05:49:06PM -0800, Yanghan Ye wrote:
> In mtk_pcie_setup(), the controller capability check tests
> `max_speed <= err` instead of `err <= max_speed`. As a result, a valid
> max-link-speed limit lower than the controller maximum (such as Gen2 on
> a Gen3 controller) is silently ignored, while a speed higher than the
> controller maximum is accepted and programmed into pcie->max_link_speed.
> 
> Invert the comparison to `err <= max_speed` so pcie->max_link_speed is
> only overridden when the requested link speed is within the controller's
> supported capability.
> 
> Fixes: ade7da14954a ("PCI: mediatek-gen3: Add support for setting max-link-speed limit")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
> ---
>  drivers/pci/controller/pcie-mediatek-gen3.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/controller/pcie-mediatek-gen3.c
> index e2fb6e372..970efdcf1 100644
> --- a/drivers/pci/controller/pcie-mediatek-gen3.c
> +++ b/drivers/pci/controller/pcie-mediatek-gen3.c
> @@ -1205,7 +1205,7 @@ static int mtk_pcie_setup(struct mtk_gen3_pcie *pcie)

More context:

        err = of_pci_get_max_link_speed(pcie->dev->of_node);
        if (pcie_get_link_speed(err) != PCI_SPEED_UNKNOWN) {
                /* Get the maximum speed supported by the controller */

>  		max_speed = mtk_pcie_get_controller_max_link_speed(pcie);
>  
>  		/* Set max_link_speed only if the controller supports it */
> -		if (max_speed >= 0 && max_speed <= err) {
> +		if (max_speed >= 0 && err <= max_speed) {
>  			pcie->max_link_speed = err;

I think this is still somewhat broken.

"err" is an unfortunate naming choice for the DT 'max-link-speed'
value, especially since we don't explicitly check whether
of_pci_get_max_link_speed() returned an error.

of_pci_get_max_link_speed() returns "int".  Documented as "Return:
Maximum link speed value on success, errno on failure."  In fact, it
returns a *negative* errno on failures.

We implicitly check it because pcie_get_link_speed() takes "unsigned
int", and passing a negative error value is interpreted as being >=
ARRAY_SIZE(pcie_link_speed), so it returns PCI_SPEED_UNKNOWN.

I think this is the only place this driver sets pcie->max_link_speed,
so I guess it's zero unless DT has a valid 'max-link-speed'?  And
pci_host_common_link_train_delay() gets a speed that might or might
not be accurate?

I guess this is an improvement on what we had before.  But this all
seems pretty ugly.

>  			dev_info(pcie->dev,
>  				 "maximum controller link speed Gen%d, overriding to Gen%u",
> -- 
> 2.43.0
> 

