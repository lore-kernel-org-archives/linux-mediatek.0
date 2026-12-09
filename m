Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F04606A32D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 09:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tY6Y2pS8;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j9bOdkTy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WXImok7r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GzsKeBJNq4IjIrHJTRINth7wkicfwi8eaK0PoMRSz90=; b=tY6Y2pS8uxVi9u
	N72feMhukx5ceKp1DjB0Qh30YYlB97pcnhlTKUZYGAgrC6BP/4SNcJ86jis+sHSrOaW8YhdIvbEVX
	Do58V5CvROmKynrh6VKTJdxKcEYNKF7U3afplmdwzkeSsjzaQI5HP5bWv0k613yjpCPBA251/kLZr
	js1OVhpj5lUXkJYuyGGkfW2JngpfvAXY16LlOEbMmVdStQp3LEVICPnBBrOIjKGjbH8W2NUZsBGzZ
	n8NCs8BDrAgGkOqgv8VCGA72ErdSc/EFY6Zj1IwxS8j1+JFRWtaI6awzxOhxXZMU7701wUNtAMKOx
	9lHJm0cbv070Xy6JI1Wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDz1-0000000BNuS-48QW;
	Wed, 09 Dec 2026 09:29:08 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDyH-0000000BNeT-3EDC
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 09:29:05 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aSkI1111147
	for <linux-mediatek@lists.infradead.org>; Wed, 9 Dec 2026 09:28:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GzsKeBJNq4IjIrHJTRINth7wkicfwi8eaK0PoMRSz90=; b=j9bOdkTysXcD8jyb
	+x7K0z9TvXnCePLXZdD1XoWoUCnrGDyYcRJCARRDjLPbxYLs4mDIaSOJsqtBxko0
	YYpYtWKfNfxklkuAz5B0/FnE7+ODyzqONxstrDOST7+txCduMVWmYp/0tqQl8yW1
	YfWJlKTpoaXvvc1C+nr0uZ4Y22aettX1NHyXBPx0/NKbJl63lRx+v9X8Bobd/AGC
	cdkijH+0APNwYuj1tGO74mh1hkLkMVEwMN0Kifqfb4XA6Jsmk6tuNK8VQTPmOXVt
	YGMBVvzk0oqXeweHsbE7yOrXg25CI4kBDnCEGc8hmeDRtRq5t79irr54fLeTn0+K
	bjHSTQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1auxp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 09:28:20 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-550b1b21674so1381301cf.1
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 01:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808500; x=1797413300; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GzsKeBJNq4IjIrHJTRINth7wkicfwi8eaK0PoMRSz90=;
        b=WXImok7rlCOGtOSPfpQhWzHe3Mc/fwoLq653SctBNrqT+i7paxRPfpZePNac9Q6gb4
         w2Gv2jwTV5rwRx10Tf2VMsR2Dca8JM6WXuD0MXkF37Wp2tTYPDIN/ek2k3NKHovhVabR
         ccZRD6PxYkQ0R6XqT5mYOz1EjU+5VEn+e5UlAeMttxCEeZInqfqcJNjlthvc/LB5Dg9D
         ei7nCh6AqNmZqZAHcF0q9Ew0zmT7xyrRMGBmHMni8HhTv8obfy+2yUDqW+o9/i16iRRj
         9IAbjEKCP6nE9FgID+4eSJJafSa/xN0e5HqlsbGRBZtp4nVgLx6eRLasS8ayYLeQNWLP
         1Ypw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808500; x=1797413300;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GzsKeBJNq4IjIrHJTRINth7wkicfwi8eaK0PoMRSz90=;
        b=ORf3eXgA0zwqX1sHZLgnMZixhGe+GRBsYOJHvfGR0RGBrdf0Bw58HnDDwj601d2MFt
         cnD3LZ4Pv1RsLyDAQhDGxmAvsYdQXiDoG3hRsqUY15/RbsVnGwz5hikEK4U9EjkhqM5l
         FmmS38ilfdzFAkJjNGHw8pBnET0J0tGH5c1EFPN8q7dknjkeDTFX3QC0y4Hj0py84rck
         5vV10YTJIVgVvEsxZEEMoUjavGzOrt2lW3q2198vmqm7X8MmKGN9+wLZynoSR76F7R4Q
         aT41FrrZb0qd2wFoao6JKouNi2Rf9V1nOsGJ6Jm2wF17Zna8vYBizP4AQA/859n8F+jj
         2x3w==
X-Forwarded-Encrypted: i=1; AL+hErGcBmcF4oAbjVBipJQXhD68/DIo0W/v+1OpusKiMTdjK7G+qhfHbPjfh3SS0rroLiSNXUyHfpILFSXLiB+XeQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z99iMf1xsDsTAWBx+BpGmRWLMhpGqEL7rsCQWlD7w53CJBF/kCw
	a7Uy5oWRA4iKXiFpUzIS7c5ZpDorGecDKi5TDw0xvQLJ6SDewHDwGuCXnSmLUt1mHqbd8DOJq6y
	xLaR0qPaFdudtVKSIZ2/auFFyn2TvvkOqEWhlOxdpk4NXAJ5iV6tYslTqe49wyH3e3gjbNczBeQ
	I=
X-Gm-Gg: AZFdTZenlsJ1O3C+HvI2tk/jr3lEcet/5UyRGkYBlxbg+AkFjlV4KLBRaKDwzr+2Ni2
	WKaerszuDBDFOOcW6irOLvCinCbvGe801wVsXRMENU9ceGjezMHiAetyoPDO1FQ+GyK5sgRCa7y
	h+tB1KoNB9rX4tV6fyrkkZWRKbpBnxyJeSxm0X+i1buH0FUTOp2vI7fY0P6CQC4nPU5++tiX2pP
	mJAlD+QU82GCAYpyaKjuAMbJtVa3lvXgXBN+BOqyvAY379x+0Pf5uyzIDK30ny0ThSYfpBJVcHT
	808YSjL8QUwuy9bpyRJZCsNPigS3buY5CNQLO1KsY1gQjtB0nLyJORvg48ZDLBa6yV8G5cM01XO
	T8hkLaQR3CguIowdXXzdbU+j1ZQT/CVPou6zl/gCXGDHAjXu7VVV63KYEV90fHV9PfJIxTg==
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr7875191cf.3.1796808499813;
        Wed, 09 Dec 2026 01:28:19 -0800 (PST)
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr7874971cf.3.1796808499180;
        Wed, 09 Dec 2026 01:28:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9984fsm59131866b.83.2026.12.09.01.28.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:28:18 -0800 (PST)
Message-ID: <613809af-317d-461d-98b7-4fa4cdd2b388@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:28:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 07/14] thunderbolt: Move ICM mailbox functions to icm.c
To: Chunfeng Yun <chunfeng.yun@mediatek.com>,
        Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Sven Peter <sven@kernel.org>,
        Yehezkel Bernat <YehezkelShB@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-8-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-8-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 168lzIx8Ts9Ap0FiNs_1OTWPrRnXSDfc
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b191f34 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=zt-FeQYFpbEuUI51LcEA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX23t9syPHgwCz
 Svyxu64E1goYfXobvg6naZK4X75k30k/BHO10miyT1PqaLfIBNZ1Ga8bssdWn2shEOn721Kh2DU
 60IWA1fGwvGwAROQ3RUlwawPq8vxQDvfzim9Tsw/MXRV4pghkRzh7qjcz3hyBbCLUbwzt+tFld1
 stKrOsX0ax+9B2piHt1gSIwrIYf3bJvzdwUTex3Eu7WBoRvHye41As37zkUT+OCCt/lanAw2mZb
 N9OqhMHgOjfGKroHh2iYUeJNyF5nFmSMo9ySQ3Hv9sPNVtIprueMSAW532ZUVuv9v/5hwVqSy0G
 IOwrmMgPGCak0bpcSt4RQtwNYccT4nNGhmjCkax68ebvUzcfWh3hG/SI/Xq0RCEpoOVKV/t8TAT
 CRbQgnLhXv42ODojmFdMICK3RL4GOSJs6RvyTQjiJifayVC/2UiZ2EKR5Qs9TZW7qKMzsv9qJSE
 P2SMc7PAQ+W5N5Rd2mw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX8FmvHRvuUV9Z
 D81M3PEODPXw/k9Fe+phWVuTXpx/Tu5aEonIXbglANLnqRIiE7bFPfl3SLS5xRIEGqb9DlvvFk/
 NlwWITnDDIhISKZZJtu7KBhrvQkL9jc=
X-Proofpoint-GUID: 168lzIx8Ts9Ap0FiNs_1OTWPrRnXSDfc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_012821_970042_5691CAAC 
X-CRM114-Status: GOOD (  14.19  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> In preparation for modularizing PCIe NHI and ICM support as a separate
> driver, clean up internal helper functions so that they do not need to
> be exported:

[...]

> +/**
> + * nhi_mailbox_cmd() - Send a command through NHI mailbox
> + * @nhi: Pointer to the NHI structure
> + * @cmd: Command to send
> + * @data: Data to be send with the command

Might as well fix the typo: send->sent while at it


> + *
> + * Sends mailbox command to the firmware running on NHI.
> + *
> + * Return: %0 on success, negative errno otherwise.
> + */
> +static int nhi_mailbox_cmd(struct tb_nhi *nhi, enum nhi_mailbox_cmd cmd, u32 data)

These functions are static to icm.c, but perhaps it would still be
good to swap out the prefix for icm_

otherwise lgtm

Konrad

