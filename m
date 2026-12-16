Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6555D606A329
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 13:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eqIGAFhO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TCg+Wo6m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Subject:Cc:To:From:Date:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EDcL2XZ2gPLBmcbg2KpfRpcQCoKt7ydchSTdiGkolkI=; b=eqIGAFhOHQdYmO6a4pjFiEOPGV
	F4EGXs/nWMXXe3/fyPWD7SO8PR/rEle9aYC1xG3r9YMlCJJldJpimSOxs/j3QHB04x9f4Y+tKIuWY
	mkhPaElowIEgmY1vN8voeTiXY+JX60o28VyUXw64od0gm+iqYK0HnVqqrL4iPpB+ffJGQhlhQeKSr
	WG+Iy6O8cQL4NPPcQaOb4x+bYEQym7k/dS0rHRbw5qOxNUxykxsixQ1iFejcJFLJqE4qHS1wibBoy
	GPk3xn3+BJ3FrOQuqKoZrFZu/a/bOyAQCj6L48yCUFuXN7y0xVrssSo7XmOwxMgCwGxin15fXQLhx
	TgDlX91Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdovM-0000000DqCY-2Z9S;
	Wed, 16 Dec 2026 13:20:06 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdovJ-0000000DqAB-1iEm
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 13:20:03 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so5965e9.1
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 05:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797427199; x=1798031999; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EDcL2XZ2gPLBmcbg2KpfRpcQCoKt7ydchSTdiGkolkI=;
        b=TCg+Wo6mk0a1w3ey68N0gSil4l7Bd/wxkW23Nb99ISjooYyqlihcDaEgzG93+GKpWK
         GasvJ44JNUqTJ4i5UEVed80zNKb97clVSuAZTocv0u9sAg8EhJGjID+lw1MPtadU69PG
         62IEqQUbRVI5/xiyaEMVMk4BDhyMak9rwielADVTVe8XIgL/Sp+k3QuQWj1Jwd+C/OTx
         kENNgqrlzD79iDeg8yTh5QdkRmuzRcyRDkrCckq4FkB0zpZqBYHh9jJWtpexZzDIhvQ/
         csn2n2CfbJw3coo9MXgP5OB0Z5aB6ZhWjZHg3LGm/Vsf0uMc6OCsnlgI0XrYGwfMk5K2
         RzDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427199; x=1798031999;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EDcL2XZ2gPLBmcbg2KpfRpcQCoKt7ydchSTdiGkolkI=;
        b=d5vqlKkfcMO+FZUuu+qnTOHFALwB/lHhBIIKO7dryp2lZNFDve4Ey9lP1xSth7VU6T
         swmuPsXVSkV4TjX38QMjhYjsI8f8a8YWx1pehGuZVjJgc0/39BuQ2hXwUlnbkOw+E0II
         n1EaUaTrMjnmPXiki+7AVK7WT6m1mmtNlFRdNWQwF6MeZWTvlAURerpJ6Hb2aMnQtoI6
         e/AjM0jtob3ccO41RGWRFLZfXBVUBBfIj1feMIhwd/Hq7mlR+ClQ764iLFJLj40ZL6Dc
         mA77S4k/8DAa4iz1K6Elvre8xigWXz10YefF2FMNAEAXEk/C2Ie9+OtE1sydmF8P2o0T
         6J4A==
X-Forwarded-Encrypted: i=1; AL+hErFBUHVZZ6QRDKxRhiZI9DJZSyRGO3EExsSuSJxNAscMeR8zsb8vXRXZrq5dy3hVspLbPMM2DnxvxW16blEyfA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHCtseRlRNEhb4WNspOmzdbIDyF6aH/DIAe/k7wU3ZVBuKHhPpK
	V12LoTpDwHMC1/RGiWEabeY91qF2rQmEAO6IklX7K4RhMA7eNXbmZhSE
X-Gm-Gg: AZFdTZfV5xLRsKrQXchS/bK7cIucO5dFvZug9LX6IS967Z/oi0FwcAmhiyoLesiliyh
	fD49RLCtOYd4EQ6/B+GqPB105mnc9+1E1W/Ri77Mwpmyhai7+8a985MnOS/yCa6VP+xB6gS8G6A
	shhbIO7PtE/66R0gS9QdZxO0+CrFSKFlzGq1Xq0mKwdAJR4/nNXhYGQ3ptO4wHM/K8KibU5RWlh
	Xq5wU8topTA3wMGc6vWJUyzhJ/nAU9b9lVI/7epAcfA8TYx0QQIHzn69Y+eSSsUiObywoRszS6N
	vVxrRR6eyWHWhG2XXj/bcdT0NUFWlM/Kw/K/b/fE96zm1PIp39eaJ4JPWsiECKkbwg6XsCLEG/Y
	Uva+TyHzp4eGW0WpcEBqZFnTqIpwRkMYTe9m7xEEQ4RMQtYLqMfeC8LJeGhMVSR5MjA1v0Y/x4e
	bHkG+5yVQ4iQk9FrHFwg0V60N9uBXs7AlWWqJ7n0r1eFfw7nP2ZXkeTbXasgYoQ1mGqR3sOVMON
	c6MOFjuIjJ4V81CE2BJLeEJCGVMg7tU8sV9MlYUavAv0inbKArl26hcfoGI7m0RHIdX+11o4AgN
	xvIeadU/LRGG12sDJxarsrbKy1Mw3/Iw4fuY0fKSEo5bZfHpUUID4/2rhWLl0T5+IM4W/bAla5b
	RHcl6xQzbIF1qtVR6Kw8GY6RRC1H0ppMWBNYcug==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bd93a181b0mr41499835e9.11.1797427199062;
        Wed, 16 Dec 2026 05:19:59 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92876c72sm56363635e9.2.2026.12.16.05.19.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:19:58 -0800 (PST)
Message-ID: <6b228ffe.8311a98b.14f5e6.9dff@mx.google.com>
X-Google-Original-Message-ID: <ayKP-pgG6rbisa6n@Ansuel-XPS.>
Date: Wed, 16 Dec 2026 14:19:54 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v2 2/2] net: airoha: npu: attach passive devfreq
 scaling
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
 <20261216063717.1771359-3-ansuelsmth@gmail.com>
 <ayKO32b5kfNxaWAM@lore-desk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayKO32b5kfNxaWAM@lore-desk>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_052001_472072_3D893E5D 
X-CRM114-Status: GOOD (  28.94  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 02:15:11PM +0100, Lorenzo Bianconi wrote:
> > The NPU can scale to different operating state from idle to normal to
> > turbo. Attach a passive devfreq that will scale the NPU frequency with the
> > CPU with the use of OPP table and opp-required properties.
> > 
> > Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> > ---
> >  drivers/net/ethernet/airoha/airoha_npu.c  | 60 ++++++++++++++++++++++-
> >  include/linux/soc/airoha/airoha_offload.h |  3 ++
> >  2 files changed, 62 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
> > index 4d3195eb00f7..107b2ed61273 100644
> > --- a/drivers/net/ethernet/airoha/airoha_npu.c
> > +++ b/drivers/net/ethernet/airoha/airoha_npu.c
> > @@ -12,6 +12,8 @@
> >  #include <linux/of_platform.h>
> >  #include <linux/of_reserved_mem.h>
> >  #include <linux/regmap.h>
> > +#include <linux/pm_opp.h>
> > +#include <linux/clk.h>
> >  
> >  #include "airoha_eth.h"
> >  
> > @@ -656,6 +658,62 @@ void airoha_npu_put(struct airoha_npu *npu)
> >  }
> >  EXPORT_SYMBOL_GPL(airoha_npu_put);
> >  
> > +static int airoha_npu_devfreq_get_cur_freq(struct device *dev, unsigned long *freq)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +
> > +	*freq = clk_get_rate(npu->clk);
> > +
> > +	return 0;
> > +}
> > +
> > +static int airoha_npu_devfreq_target(struct device *dev, unsigned long *freq,
> > +				     u32 flags)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +
> > +	return clk_set_rate(npu->clk, *freq);
> > +}
> > +
> > +static int airoha_npu_devfreq_get_dev_status(struct device *dev,
> > +					     struct devfreq_dev_status *stat)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +
> > +	stat->busy_time = 0;
> > +	stat->total_time = 0;
> > +	stat->current_frequency = clk_get_rate(npu->clk);
> > +
> > +	return 0;
> > +}
> > +
> > +static struct devfreq_dev_profile airoha_npu_devfreq_profile = {
> > +	.target = airoha_npu_devfreq_target,
> > +	.get_dev_status = airoha_npu_devfreq_get_dev_status,
> > +	.get_cur_freq = airoha_npu_devfreq_get_cur_freq
> > +};
> > +
> > +static int airoha_npu_devfreq_probe(struct device *dev)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +	struct devfreq *devfreq;
> > +	int ret;
> > +
> > +	npu->clk = devm_clk_get_optional_enabled(dev, NULL);
> > +	if (IS_ERR(npu->clk))
> > +		return dev_err_probe(dev, PTR_ERR(npu->clk), "failed to get clk\n");
> > +
> > +	ret = devm_pm_opp_of_add_table(dev);
> 
> I guess this change is not backward compatible since the device probe will fail
> if the OPP table is not defined, right?
>

Yes you are right... The idea is that if clock is there then OPP should be
also there. Maybe I can update the DT patch and make it a required
property?

But still I think code should account this right? So -ENODEV should be
ignored and return early... 
 
> 
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "failed to parse NPU freq thresholds\n");
> > +
> > +	npu->gov_data.parent_type = CPUFREQ_PARENT_DEV;
> > +	devfreq = devm_devfreq_add_device(dev, &airoha_npu_devfreq_profile,
> > +					  DEVFREQ_GOV_PASSIVE, &npu->gov_data);
> > +
> > +	return PTR_ERR_OR_ZERO(devfreq);
> > +}
> > +
> >  static const struct airoha_npu_soc_data en7581_npu_soc_data = {
> >  	.fw_rv32 = {
> >  		.name = NPU_EN7581_FIRMWARE_RV32,
> > @@ -804,7 +862,7 @@ static int airoha_npu_probe(struct platform_device *pdev)
> >  
> >  	platform_set_drvdata(pdev, npu);
> >  
> > -	return 0;
> > +	return airoha_npu_devfreq_probe(dev);
> >  }
> >  
> >  static struct platform_driver airoha_npu_driver = {
> > diff --git a/include/linux/soc/airoha/airoha_offload.h b/include/linux/soc/airoha/airoha_offload.h
> > index 7589fccfeef6..ac776dc31487 100644
> > --- a/include/linux/soc/airoha/airoha_offload.h
> > +++ b/include/linux/soc/airoha/airoha_offload.h
> > @@ -6,6 +6,7 @@
> >  #ifndef AIROHA_OFFLOAD_H
> >  #define AIROHA_OFFLOAD_H
> >  
> > +#include <linux/devfreq.h>
> >  #include <linux/skbuff.h>
> >  #include <linux/spinlock.h>
> >  #include <linux/workqueue.h>
> > @@ -167,6 +168,8 @@ struct airoha_npu {
> >  #if (IS_BUILTIN(CONFIG_NET_AIROHA_NPU) || IS_MODULE(CONFIG_NET_AIROHA_NPU))
> >  	struct device *dev;
> >  	struct regmap *regmap;
> > +	struct clk *clk;
> > +	struct devfreq_passive_data gov_data;
> >  
> >  	struct airoha_npu_core {
> >  		struct airoha_npu *npu;
> > -- 
> > 2.55.0
> > 



-- 
	Ansuel

