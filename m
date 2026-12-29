Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAB8606A689
	for <linux-mediatek@archiver.kernel.org>; Tue, 29 Dec 2026 12:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0YDltAq3;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BL9/lGml;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MEtU6/wd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=; b=0YDltAq3FxxEh7
	G7R2ZPXRntYXuuYIHN64HKoKQ1VdbECTURe3OOh4cFJXegmVJ3W9BxwmxDoNjqgFm/EbQshrXb3i4
	deVoFMKjgMxYqCmhOcT5z+cGgXgG+A/vHPhXtWpZ7w4zhLNhdrZDU16QZbVwXHBw4wt+yhH9gh9nc
	DdAe5uACXCX1BeziQLz+ipUwSt1hYUSQ0Zfjvvj/jGmWQE04Wm7XK2NBhCP0ImVvm9V89YEb1HV87
	TqlW1ryGtL55Jg/IxgJloF/C8vucIid2rUi2GX4i8B5t7JdEJn/9pSPFq2ZlORLBQrSlwkZiRT9qH
	Bnn6dEoIa+SgeKNMmGAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWi7-00000003xpw-05hx;
	Tue, 29 Dec 2026 12:53:51 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWi4-00000003xp8-2IHJ
	for linux-mediatek@lists.infradead.org;
	Tue, 29 Dec 2026 12:53:49 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBlOfM2932807
	for <linux-mediatek@lists.infradead.org>; Tue, 29 Dec 2026 12:53:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=; b=BL9/lGml4/oWgZ+v
	BCqsjtawE3Fdc5sA7brgstwyg0E1muz3PqpkMBr1VwB5OW8c0J2BeU6DzAPjvdKf
	LLRc8dku+eObq09TmneXFTb6m9FD6ve9g/HtOLBq3V5s8ioiPYwozOcYD/R5GyB2
	GsVz1qrgnLs0k8xbF814jT+NOf2KT49GBUr50r9W3VPiDaGEDxZDHgmIq5PMXO2e
	YqDJrLhjYmRVIWV7viHQTuW2lP59wTrTI7D4mtjV2NeLH3jBhmX8TPmHO9ZzoLof
	QS3tShhwLMryIQ99aZd4IKdgsOiHncmMzaEZzj3IJj0rp8OOvWu5nEZ3MPlyT0mv
	xNBDDw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qjc9a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Tue, 29 Dec 2026 12:53:46 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso5135151a91.0
        for <linux-mediatek@lists.infradead.org>; Tue, 29 Dec 2026 04:53:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798548826; cv=none;
        d=google.com; s=arc-20260327;
        b=S0muRO+85hyVhd/W8cAzQfpjp4kRByFp4enBTpP3XLGE5L//xCMT5AunOBTzD5plzt
         xKhpwpRCFMklKRLIT8DL3tuSWuqRFVEI8JbK+Bc3B1jevNF+jNnsCjv1lyZxYEbH7zdx
         ml42Jmozt19cHl6MmCjgtoup/mBTP+6KU66on24yFYeGFKgc6Vli0PQqM8yTroT+Y/NF
         VNHc9neHx4X9oSw6otbXXFHXa4qEioSDU/NtRTLHJUk/fjCPHU765gn7DqIA9HDiBNlM
         EwRRmxteVYUmAUUWM7hSR7ylVQB7LJdSZBjoDGQepXxLnz8jQBSgvbvO3Vpw7EhOmpbr
         84dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        fh=cGy03DHquPxgLO/9uOhsajKh941ncU7S04AvZPMKpoU=;
        b=QwcLHKapvzmvnMZCoLc1/a6faKL10JPo94IAzkgYxRH/8IHiCjmd/A2r/xVjdyGs1I
         V7fqnXhDfPKYfMYijje7Ev5xuIKyFmbjfblFzym7PxUFsC/j0AQm7h3GUzeSHrgLjdZT
         /NhG7No3yi2JLnWmU0qPFiw3338vEpoESp4TuF0lxwGIViQyGFY6EFIiZc1jOIOWc2Cu
         Ga7GMW2/lgLRnfhEvlQJlCsF3T7MiluLdot4f/AQR7RcmEIsz23IRGN/WEW/gyXEyrA9
         RmUYvF0yMyx/Dstptoj4dOOIogX7E6i+i1aabbm89BfL4uFs74M8qeyueuPHKg4Qs+Om
         GesQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548826; x=1799153626; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        b=MEtU6/wdkJGsIkD47IShSgqPZSNohGbuwSgXsKkPiO6U1L65LKgEGPREUV3AhBiUCZ
         gfnvrDBB/6l7xFJyMRZhYC4VGDQiJwepSh0cH66A9q9geY6/g147v/sx+5IbQK982AXI
         Nsjfx/28pHXLbpkocXVXKSMNOCby9xiM8dCf1yGv9zGlkyNGwXmnzsGcgK7Iiiw7W2vL
         IkYhUB3S3GvHAeIcgfIxgyL9D1UTzwj6O5bwbrFJRCVeOL/Nv6rFsCFksiHSL/+5vwwE
         NyRB97ks4qEXO8TDmQDP5c+bFHLFME1RjHO5GFEExAN9yRGk06RFK4XWvzUkj0Vx2giD
         raHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548826; x=1799153626;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        b=ApoB3m3650MGXKZGaPmutemjT7AjKz2c/MXRdTgXnJDs5zDBxUpQlReXeFNzGo3PsZ
         6K9y93NvL4HEb3fb/Lmz108bzjWMmaXV2otE+PjhzxMEMdSHSm3y0DTJ1ZFKhZkAycz7
         FF3IDMBKFUsRKjn2mw0mp7dYjy/K3sR66mfWRgE3+oNkylI7zG2WuvofrJbdJ6GrxBi1
         JOCl9vAweDIoHoV9fv0oabmy3qpP+8f+GditmvbjOtQTdEK1vjZ3Fmex/2CQsiCB/2VL
         sZD9P4YfR9A1gDMgq9muQ4Ouf/UalKfBGoTa8PxFkLJg6GgqVgKrM3FLmwHppmgNy4Mt
         Sw3g==
X-Forwarded-Encrypted: i=1; AL+hErGfOsnefIDP0oFubb8fotqbmYQh2TjHY4uLDPhR8FzKv1F0ByXuYkpOgxv5y9vCsfWi20lvgMyngzjWvnHCwg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGmy5hdp4AYubp3A5clAhyVQrux1ZlwbqJSZRi3kmQl2TXA0ccy
	W82olEzkLedmnV18cMr1VXn0TFKSn6i+cZdI+e09pMq5RrgN1vKf00BibOAyIPHGZtEP1CnMe/0
	56Q8bjwQ+0VnqaxKv7vAVl+/eSOGbq9vWJS8Hxcye/Lz6DJHWBnjpVARMWb1iYdhON+x5uPxuXq
	PmLmZsQJUw5A1jOkf7F3Mv1/QgzpUcBpNw7JAdTrolUY6toTC6bA==
X-Gm-Gg: AZFdTZeXwz3qUd2tJjoJT73pk5D2TFYSklVnDS1oLlKD4VOiFnrtKlQbABSTP5nnk+Q
	Hz/FpipXtpdXlQEDZwG5wx85gT+v8bBn4a6jfi55tqUt/ClUVhRDep7jxMcKGW6OiD0Z1OEKTnz
	NOFSpRaibaeo7Ky9Z172gzrgcotREh9aTrGnhYjQY+ToaSO/7xC+jeYR20O6TGBZzfIAeU
X-Received: by 2002:a17:90b:1a8b:b0:3b9:ba01:b91d with SMTP id 98e67ed59e1d1-3bbbaed1824mr14867469a91.1.1798548826176;
        Tue, 29 Dec 2026 04:53:46 -0800 (PST)
X-Received: by 2002:a17:90b:1a8b:b0:3b9:ba01:b91d with SMTP id
 98e67ed59e1d1-3bbbaed1824mr14867437a91.1.1798548825657; Tue, 29 Dec 2026
 04:53:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 13:53:34 +0100
X-Gm-Features: Aa3M54q958zRL9DSI1W4-KgUD6lECfLxSati-5axsD65XxwXzNUXDGwOI4A7yyo
Message-ID: <CAPx+jO_-TgrvuSm3E743ZiG+k5s-GyvMgtLOXJZ3bem2LtS9ig@mail.gmail.com>
Subject: Re: [PATCH v4 2/9] pmdomain: core: export genpd_sync_state()
To: Brian Masney <bmasney@redhat.com>
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Russell King <linux@armlinux.org.uk>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        =?UTF-8?B?QXJ0dXIgxZp3aWdvxYQ=?= <a.swigon@samsung.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Maxime Ripard <mripard@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b33ad5b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=20KFwNOVAAAA:8 a=LhkHyE_8kmBUCWTFjpAA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: siXuZ4iuKxrA2oKV5kzkr_G_ouMaKTRO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MSBTYWx0ZWRfX+sDQdJXHL/sZ
 68Jjxrsu2SJxHPgiusuOEkgfnUc1bIWQ8jFUb6lLtMw5ZhKoc/EN5nlrDhVe8oluJgg1JHia1JP
 Xy+HXbRtIMTVOPRAgqC6MnkMVMo39o/N88O0Xo7DJdthKnjXNjOP4udCO8BVAPr26O32b17+rce
 iPQjGXqR8GZqcJs2Iz5Gf+OIqwGdPHaC0Swyyy5fZodLdKvU8ZgKSBQBrouEM93S02mYUiqhHE2
 vEpao7EKu0nW8TC5MG9VGHsdcq1t1UP96pJYLysDAOoUoYC8PD1WYZ3kW2Vwcva3cbhKifyYoIg
 +XRrkivYvQ37iG6cc76BMWtnuIj+JYgT2CF2bq3HLvjCw8VKRz1VMoJl8Vnz8kP4tgn6hqXnNXF
 VxzvJ0i6C6eQxNAqwTL8X3Rt5eoFh3/4tKtGf6ANxCbvG89oOxDCnodg3UH6rK2m/c6N6pypflT
 lhpd0GEjqeGJmZvwiZQ==
X-Proofpoint-GUID: siXuZ4iuKxrA2oKV5kzkr_G_ouMaKTRO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MSBTYWx0ZWRfX8MFCzLvBUPyX
 4EBP/AuilKiS4N3iQQuNLtzs6hYLJhWEGumAXDX3SfAteRLlBau3e8W5Bz8laZf7LNBAMF9PK/u
 SoC/j48dcjWh9Bo6kUT0AWP9Ry4SKL4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_045348_590889_C375D8B8 
X-CRM114-Status: GOOD (  18.25  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> A single device node can be a provider for several kinds of resources
> (clocks, power domains, interconnects, ...) at once, but the driver
> core only allows a single sync_state callback per device. In preparation
> for allowing a shared sync_state callback to be installed, export
> genpd_sync_state().
>
> Signed-off-by: Brian Masney <bmasney@redhat.com>
> ---
>  drivers/pmdomain/core.c   | 3 ++-
>  include/linux/pm_domain.h | 3 +++
>  2 files changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index 964e44c2f78f..fb40827895df 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2780,10 +2780,11 @@ static bool genpd_present(const struct generic_pm=
_domain *genpd)
>         return ret;
>  }
>
> -static void genpd_sync_state(struct device *dev)
> +void genpd_sync_state(struct device *dev)
>  {
>         return of_genpd_sync_state(dev->of_node);
>  }
> +EXPORT_SYMBOL_GPL(genpd_sync_state);

For now, I suggest we keep using of_genpd_sync_state() as it's already
exported and does the job. We can discuss if we want to change that
later on.

[...]

Kind regards
Uffe

