Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DF2606A686
	for <linux-mediatek@archiver.kernel.org>; Tue, 29 Dec 2026 15:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JTmchxeG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5kAFxWw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OZt70bxc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=; b=JTmchxeGXVNaRH
	h2AwZyj8FiC+bgFWeTHEpBVH2WtCviXfgsZE4dSJzVtrAlP+ppegbCajR35CUGipRQYVIe8hh8bAV
	7UWhjVabjCPcBY6fHTEOz1de0kU3LrtkUS07X3sWFQZHJTj+jA0ddydhlCElY3za9PfTiptPY+9xk
	mqbUJQ89RQ3p36WznI2LQLMKq2EolyXvIRvoB24ElG/sh7ElQi3Cw2tckud9E9l2JfeNCHcaToTEw
	pjhrRCWUxxbHkWJDYc9MaZlZu2XRRFcVjEiKzuOrCJhrisGIZII0sRbPss7q9+ozFp+iwcoDmOfsr
	SX34rriTSlQUV+3D9Bjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ8u-000000049fT-0JyR;
	Tue, 29 Dec 2026 15:29:40 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ8q-000000049eV-2tYV
	for linux-mediatek@lists.infradead.org;
	Tue, 29 Dec 2026 15:29:38 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkhnj012032
	for <linux-mediatek@lists.infradead.org>; Tue, 29 Dec 2026 15:29:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=; b=i5kAFxWwWakL5r2T
	FLRj92ggShA4YdvsFA+BhIjnTkDJTkmTMlv7EIGO5R0K0pMTj2ObDUg6horztBLM
	1sDfVfavEQ3rvx+uLp1DQeJVtqSvdSc33hY3wV8Fr9oAWgglU679lcEDYRlsUI+i
	PHPu8Kf9tVRVxbwb//dv/dY6Dx94pF+fiM/Ffa39LJF78A4QGVnHfjlrXYljZ1T/
	CnJIHIQAc2UDk/KgXliuwZFET2fFVCPKye4+BEUS6GKYQGi10/xJn2jKWSm2x6zz
	yhi5N+hmQ7nBZt1F4LppT6MU71Sk/gCG+/flMok8RU3x4KZWD1XlByLmID9+sJHn
	fSzQnQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jutvqbrxp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Tue, 29 Dec 2026 15:29:36 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so7446811a12.2
        for <linux-mediatek@lists.infradead.org>; Tue, 29 Dec 2026 07:29:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558175; cv=none;
        d=google.com; s=arc-20260327;
        b=hlAR72vJ0hhlySKzLDLFrjjyPrAk462kf1BBB2XBwoS73gUmmtHYWIc+IUT8ZuGtwo
         EBg3dQyvdZEcYFXUhcVH48texuY6hNopKC0FOdTG8fd5B0jV9ZfEzDIyRpVUtqNfLdJR
         ICHHYhzBl7KguIIXXmZQ3CoZieoYeLNbctY22sIwEzJT2U0YV3837emC01vTKmpNBkKH
         +wuPyq6p+m8DRA+IarhwrVmW/tneYnQPtoYbsvYPsxhnWkdzCkuCeFbD68nCWX53oa9U
         1/icMLYtn6r8nxD0U+zsgND3pmfmjuKdUrK+hQjdx6f3v+i2Uw3DmmjYifiysmcij+Vv
         UC+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        fh=UPcZgLp+ZpqKOGc2LZ1YzBi0Mjk1JN9Iapc/AOOWJFM=;
        b=OCYlY4T8Z+mfApKKx/xsBJvfI/Sah9hB7xqbrgczPyXrdhvKOb7DlY9UDDvC9Quend
         VnUjt5Lu1NI1Ktw8SCntM3pmILecDfe3YdGlopN7JGHHBwxpxbhLV1FqJSfh9lb6zgXr
         a0CN3olU4jJC9noSn/H0Xf+p4V+2ha4If76Y7yTaXXopXoFDYi3GXgugs4ZQDlDnOW1M
         yFlXfz9nLqungEyEcHV5/QEed975/gzf8cijzLuAlFKbB80Cf8JCFY2uKWShAXCKCv3D
         Z13lp/YtqTTUifu1Il/DP84y7TGxzbPs5b4ZhcBfWmgeBrIZZhi90gMjttSc3cpvFGIW
         J65Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558175; x=1799162975; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        b=OZt70bxcGvyoQJhUeyiePIWvsEpGUCRIpwE6wAeEzK1m0fzSDrxcdMfyFTudN9BSQ2
         RSs5rJo1XZcf0zDhdck6WUkAE3idiUcQK6Ek8mfpTRuFZmAsN2zh8L2yAsh6Geie5noi
         ue0jAXihbyt4s8pB6PyuFlp62OORcC9p2KVPbbNklcDZczoAWea3HcbBnAxdHv7hXWBs
         0pop/WkgkVC4VPIXeRoQtS8qlVb6k/I0qZdXST4uhQK6ct1XmWJhPHNQnCBgTgUy/nzg
         YvSfzcEfsj1hH3XaKuZiUfrEBLhp2WxvNkK5XKRIlKrvfMzYrcavG0iv84JMdutrW4ko
         m6GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558175; x=1799162975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        b=dtk2OI5lk7G9ShimJa/1PhFo0SOCbLI/xEOKr7M/mTgUZcsCAHjlA06ucz9BE4HC3Y
         8QLKZffpqD/2MeQ1DhI9+1edFjSBbBMSmlv+dEC6lBn5AFdO25v5eNbI9iryrPRfCDjR
         okC6yySPQYl57HRd9XASaV1cw1Fla9v0K8Mnqt5Cb49BO/IDWw/6yHi85VacT/F8FTuW
         WHdDFIXx0hJvhKmmrA3HG7g6TnfQ2WxpKlky/YnpTMX3fVv6CeBhhQ92GdZm53kHXPp7
         K3t86GdZsc8Hr+KPGSV6JPLiQqG0EtIJtffH4zqCiqknQMHrA2asJ7oQsqLTjBgenqhF
         DwxA==
X-Forwarded-Encrypted: i=1; AL+hErGQKhwJwA7kiWV/XQTu5/8fQVtc7jSBCYm+k+Vb8wbqi4iW5jV1A9Mld/RIs0pKLRY4V4/tOuzXfxy2A0HtUA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFz9Clb+afZWT+1QKaZNyUiyDnlHEpWGRPM5wG+kM+jfQ9XOuXs
	IVxsTDpP9IUgfl6GoUUHiHxzvxHEO0Qj2mqdaK8t6lX8qASW3zvJoiclKdfjY6cw2SWJEsJbsMy
	AcBOYVnzEL1Q0WC3/sVmX6gguYpa0WPlGqkoH3UtDmbzhGM064suiMFVACAVRtY4GfSU2jk9OUX
	TSd8u8B111rtxrxJL5rxr4dwCzLE8d8xh1IySJT7b8Uy8E4oUavA==
X-Gm-Gg: AZFdTZfGq0oiNl10KfqZCQRWoqu+KlyS5THRUQpNEH6Lb3OlCXEAQxSOkmhST4puKhu
	aWJ5e7oZkMB5Lg/K7B6ez5IHjbVVWmjd+ER11izldGdk0QKYz71C+ROidu5EzIwsAC54+mjtCLz
	XNjsvjEm1QCgSyBScCQ/40r04D4bVgBEjz9hosXd6ojUVeTUEkN628AmOqcBEfuuPW1p59
X-Received: by 2002:a05:6a21:328e:b0:424:f464:c4c3 with SMTP id adf61e73a8af0-430df6cf309mr19722716637.30.1798558175180;
        Tue, 29 Dec 2026 07:29:35 -0800 (PST)
X-Received: by 2002:a05:6a21:328e:b0:424:f464:c4c3 with SMTP id
 adf61e73a8af0-430df6cf309mr19722670637.30.1798558174678; Tue, 29 Dec 2026
 07:29:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:29:23 +0100
X-Gm-Features: Aa3M54rDe0m87dVc94wfgWbEWjC7qqonyp9euip9gXRghSXD63xzU3n-oC6AU7A
Message-ID: <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
Subject: Re: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfXxX9gp2siVjWC
 Bo1+Kzopx9PY65ng2fENK7MVmycp/pmbe2v8RAmsyhoZQzyM4mL8tsru4JSevFxVfMva/l9uCIN
 +Y/CyT8Nxyh3bI1yetDKv4OW/hCFhyGy3OFYt53Uz+UAHXt/A37pEwY0iJ8aZCccfPXVVC0NWot
 Uz8yvB+ikTEiK6wyTl9FLyMBgqsJgAZWIqrjLmCwdNADMjECEmchaolqmtUHr3LVUlV8Cn4cFh3
 uMi2iy9CAuTzzbcVACDRM8LWeUEcIrfvUB0cuZVj0wU2S79LkR0lROcssB9uKG4mUo0X/GrVc0Z
 UCTnwbSR9ygnDArKlVEQaQnZHWkXcCa2jGfKZ376VI4i1jCFiXiOM4M/oXzHCipnbY0HlCnf6Av
 dLzfZo+UCOhoIm6PB414OHDKuxeHp27DidAoAvRAjIQ5vFt3dKdaqVB/CElg54IZnHjlSCeibEl
 VlnaukLbK4urJjVy2YA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX42803v4w2Sxt
 o4rG79nVvl0L6T8kyRr/pzjL3SvpId2uzlhbGjBHEt0nWNIcG8SP7ieEZZTkcrYGBz0Nw+7FMGT
 WrSgjpZtmrD6PfO1sM09seSSil3JeAw=
X-Proofpoint-ORIG-GUID: OpQjm8Z-hZ5ab4KENLGSaz7e-IpqCXZ2
X-Authority-Analysis: v=2.4 cv=G6iJgNk5 c=1 sm=1 tr=0 ts=6b33d1e0 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=OGjWj8McAAAA:8 a=20KFwNOVAAAA:8
 a=4TLvZH70k8p4G6NDsnAA:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
 a=UYjydHh6ynBBc6_pBLvz:22
X-Proofpoint-GUID: OpQjm8Z-hZ5ab4KENLGSaz7e-IpqCXZ2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_072936_747700_F7384630 
X-CRM114-Status: GOOD (  23.51  )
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
> A single device node can be a provider for several kinds of resources at
> once (clocks, interconnects, power domains, ...), but the driver core
> only allows a single sync_state callback per device. At the 2026 Linux
> Plumbers Conference in Prague, the discussion settled on rather than
> having each framework install its own (mutually exclusive) callback,
> the clk, icc and genpd subsystems all install this one shared callback.
> Because they install the same function pointer, there is no collision,
> and every relevant framework gets a chance to run its sync_state
> handling once all consumers of dev have probed.
>
> Link: https://lpc.events/event/20/contributions/2504/
> Signed-off-by: Brian Masney <bmasney@redhat.com>
> ---
>  drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
>  include/linux/device.h |  2 ++
>  2 files changed, 32 insertions(+)
>
> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index cbe05197d4a0..3d35becbc076 100644
> --- a/drivers/base/core.c
> +++ b/drivers/base/core.c
> @@ -11,12 +11,14 @@
>  #include <linux/acpi.h>
>  #include <linux/blkdev.h>
>  #include <linux/cleanup.h>
> +#include <linux/clk.h>
>  #include <linux/cpufreq.h>
>  #include <linux/device.h>
>  #include <linux/dma-map-ops.h> /* for dma_default_coherent */
>  #include <linux/err.h>
>  #include <linux/fwnode.h>
>  #include <linux/init.h>
> +#include <linux/interconnect-provider.h>
>  #include <linux/kdev_t.h>
>  #include <linux/kstrtox.h>
>  #include <linux/module.h>
> @@ -25,6 +27,7 @@
>  #include <linux/notifier.h>
>  #include <linux/of.h>
>  #include <linux/of_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/pm_runtime.h>
>  #include <linux/sched/mm.h>
>  #include <linux/sched/signal.h>
> @@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
>  }
>  EXPORT_SYMBOL_GPL(device_initialize);
>
> +/**
> + * dev_shared_sync_state - shared sync_state callback for multi-resource=
 devices
> + * @dev: device whose consumers have all probed
> + *
> + * A single device node can be a provider for several kinds of resources=
 at
> + * once (clocks, interconnects, power domains, ...), but the driver core=
 only
> + * allows a single sync_state callback per device.  Rather than have eac=
h
> + * framework install its own (mutually exclusive) callback, the clk, icc=
 and
> + * genpd subsystems all install this one shared callback via
> + * dev_set_drv_sync_state().  Because they install the same function poi=
nter,
> + * there is no collision, and every relevant framework gets a chance to =
run its
> + * sync_state handling once all consumers of @dev have probed.
> + */
> +void dev_shared_sync_state(struct device *dev)
> +{
> +#if IS_ENABLED(CONFIG_COMMON_CLK)
> +       clk_sync_state(dev);
> +#endif
> +#if IS_ENABLED(CONFIG_INTERCONNECT)
> +       icc_sync_state(dev);
> +#endif
> +#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)

This should not be needed. We have stubs and
CONFIG_PM_GENERIC_DOMAINS* are not tristate.

> +       genpd_sync_state(dev);
> +#endif
> +}
> +EXPORT_SYMBOL_GPL(dev_shared_sync_state);
> +
>  struct kobject *virtual_device_parent(void)
>  {
>         static struct kobject *virtual_dir =3D NULL;
> diff --git a/include/linux/device.h b/include/linux/device.h
> index 429e39f647cf..6303c99763ba 100644
> --- a/include/linux/device.h
> +++ b/include/linux/device.h
> @@ -1145,6 +1145,8 @@ static inline int dev_set_drv_sync_state(struct dev=
ice *dev,
>         return 0;
>  }
>
> +void dev_shared_sync_state(struct device *dev);
> +
>  static inline void dev_set_removable(struct device *dev,
>                                      enum device_removable removable)
>  {
>
> --
> 2.56.1
>

Kind regards
Uffe

