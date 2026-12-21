Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B7A606A687
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 10:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zxVj3Jpq;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=TO+q8Q7C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8j90FeRuRKq4nWVQHPon5wBm3/S4ENvjr1DhnxJxkNY=; b=zxVj3Jpq6IYoNe
	0WGpHDKiJ1egnG0W9TNeYkF/wHzVm2dLBpH70xdBZ/3SanN46DS2oM2nIjdnaVghSYrs3/Tkzkjzw
	w9NqGBCAWTPpG+/mpMPbCcY5I1DodPMDV8ga5vOgMLHF2ZV0FKfDg0ve0wL8g7R9Hj1msRxbt9iEq
	DXeHX2e38fnS9gsAAFtG/FhYk05xaYcgxNPEGlzIOSJ8c/yK6ARZK51/wxRVZeGH3H2tmtaCk33nl
	l6s98vAt4Wm1lyYrPeB2WVgyP3ypPPfXeugMLM8SCwfz88RU99b0mD5fNRh3sPI2ibXB02dMZ3Ear
	ek1i8BTbu7XBmU7HoaZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfalb-00000007jTK-2KdU;
	Mon, 21 Dec 2026 10:37:19 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfalY-00000007jRn-0AUc;
	Mon, 21 Dec 2026 10:37:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797849432;
	bh=7SSexROLgg/7IUD4DiqOK0ArlNxTu+pEdCx/mzkdlN8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=TO+q8Q7CIDN35K5vpKG1oJMKpWVXvh+/1SzffhzaXlpvoHtxyAnxI6c1UtywWC1B+
	 weNkPpGF4Eh6Ewu6hTQumhI2Aja64CX5h+I91Z0sjzNmvA8g3+EkwqfVCCl2mxsmvb
	 i/8YQMumk+hq2GAOLLWVi3TYtV9QPNZw83kuXpjp+DoX+nhDUipEwQaKUPQvKmuv7x
	 n5B2pSBaraPw98XAD8TItV1G4G9LgN+AWSSG0rHMZ684s9Xuaguo4mlsy1CeCbqqEF
	 ygC1vhFY+GUaaqqf7zQwMQKSKIouSONuiq1o3rcpI8HcyhqUwNFJKBI/7Ca8yuLD7+
	 /iz/rQ1RxaKBg==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 16DF017E04DD;
	Mon, 21 Dec 2026 11:37:12 +0100 (CET)
Message-ID: <356b7373-61ea-4a96-999d-6b0224f8516f@collabora.com>
Date: Mon, 21 Dec 2026 11:37:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] cpufreq: mediatek: disable OPPs above the SoC's Vproc
 limit
To: emcp@enser.io, "Rafael J. Wysocki" <rafael@kernel.org>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Matthias Brugger <matthias.bgg@gmail.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
References: <20261221-b4-mtk-cpufreq-opp-limit-v1-1-8df5e4db29bf@enser.io>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261221-b4-mtk-cpufreq-opp-limit-v1-1-8df5e4db29bf@enser.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_023716_267338_54850452 
X-CRM114-Status: GOOD (  31.11  )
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 09:11, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> The driver limits every Vproc request to the SoC's proc_max_volt. For an
> OPP with a higher voltage it asks the regulator core for min_uV > max_uV,
> and regulator_check_voltage() answers with BUG_ON().
> 
> Such an OPP is a device tree mistake, but it should not crash the kernel.
> Disable these OPPs when the table is loaded and print a warning for each,
> so that the rest of the table stays usable.
> 
> No in-tree MediaTek OPP table has an entry above its SoC's limit, so
> nothing changes for them.
> 
> Found while adding support for MT8135, which is not in mainline yet and
> has a limit of 1.25 V. An OPP at 1.275 V crashed the kernel during boot.
> With this patch the kernel boots and disables that OPP.
> 
> Prepared with help from an AI coding assistant.
> 
> Fixes: bffcd33313dc ("cpufreq: mediatek: Record previous target vproc value")

That's not a fix, you can definitely remove that Fixes tag.

I have some doubts, because you're talking about something that is not upstream,
and that needs a wrong devicetree in order to actually crash the system... this
looks like being defensive programming and nothing else, and this is really then
a nested loop that goers through all OPPs for each CPU...

I'm a bit undecided honestly, but still...

I will leave the decision to the cpufreq maintainers: if you are okay with this,
the code looks good to me.

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

> Signed-off-by: Erik Peterson <emcp@enser.io>
> ---
> Tested on an Amazon Fire HD 7 (2014, MT8135) running next-20261218 with
> further MT8135 patches that are not posted yet. The kernel was started by
> kexec from the vendor 3.10 kernel; a cold boot was not tested.
> ---
>   drivers/cpufreq/mediatek-cpufreq.c | 29 +++++++++++++++++++++++++++++
>   1 file changed, 29 insertions(+)
> 
> diff --git a/drivers/cpufreq/mediatek-cpufreq.c b/drivers/cpufreq/mediatek-cpufreq.c
> index b3d059a2e42d..cefc644e7962 100644
> --- a/drivers/cpufreq/mediatek-cpufreq.c
> +++ b/drivers/cpufreq/mediatek-cpufreq.c
> @@ -381,6 +381,33 @@ static struct device *of_get_cci(struct device *cpu_dev)
>   	return &pdev->dev;
>   }
>   
> +/*
> + * Every Vproc request is bounded above by proc_max_volt, and the regulator core
> + * treats a target above its bound as a bug, from the cpufreq governor's thread
> + * with the regulator lock held. Refuse such an OPP when the table is loaded.
> + */
> +static void mtk_cpufreq_disable_overvolt_opps(struct mtk_cpu_dvfs_info *info)
> +{
> +	unsigned long max_uv = info->soc_data->proc_max_volt;
> +	struct dev_pm_opp *opp;
> +	unsigned long rate, uv;
> +
> +	for (rate = 0;; rate++) {
> +		opp = dev_pm_opp_find_freq_ceil(info->cpu_dev, &rate);
> +		if (IS_ERR(opp))
> +			break;
> +		uv = dev_pm_opp_get_voltage(opp);
> +		dev_pm_opp_put(opp);
> +
> +		if (uv <= max_uv)
> +			continue;
> +		dev_warn(info->cpu_dev,
> +			 "%lu Hz needs %lu uV, above the %lu uV limit: disabled\n",
> +			 rate, uv, max_uv);
> +		dev_pm_opp_disable(info->cpu_dev, rate);
> +	}
> +}
> +
>   static int mtk_cpu_dvfs_info_init(struct mtk_cpu_dvfs_info *info, int cpu)
>   {
>   	struct device *cpu_dev;
> @@ -464,6 +491,8 @@ static int mtk_cpu_dvfs_info_init(struct mtk_cpu_dvfs_info *info, int cpu)
>   		goto out_disable_sram_reg;
>   	}
>   
> +	mtk_cpufreq_disable_overvolt_opps(info);
> +
>   	ret = clk_prepare_enable(info->cpu_clk);
>   	if (ret) {
>   		dev_err_probe(cpu_dev, ret, "cpu%d: failed to enable cpu clk\n", cpu);
> 
> ---
> base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
> change-id: 20261218-b4-mtk-cpufreq-opp-limit-ec4b544e7ebc
> 
> Best regards,
> --
> Erik Peterson <emcp@enser.io>

