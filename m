Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060EF606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 14:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tA4bGTK3;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU5FrwkO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YE2Qppx2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=; b=tA4bGTK30ZyR/R
	Uv+CqzgKQh3EyTfMuwA6HeGqxp/rnV7nz202EYlowzilLbZYOPaPaipnQTrs7a4/IjeNy8vJPn8hH
	AReUdOHKcAcIsn6ubQUuFrn6QkuSFsF2C4CkecczSN/R6ag9Mk967OTmOVk8xOrkfjDslLQ0OKEbs
	UEJWfM09305k81iP6mbrQPab/1GvQphWK5T2fhCX89zkz2rWdwlJxC0MluP8KojBmJtuqyF0/JNOe
	IuBlTai20GVpISIdD+W/IOLHbbv5Yv+ILsU9L07XQ5e4oz6ucLHnk2mvtAUZ5s4gQDY0DVHjV6R4j
	aZpjfV/RdRwEhEuS6wFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckCK-000000053qd-2tA0;
	Sun, 13 Dec 2026 14:05:08 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckCG-000000053pI-1f2Y
	for linux-mediatek@lists.infradead.org;
	Sun, 13 Dec 2026 14:05:06 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIdQku451211
	for <linux-mediatek@lists.infradead.org>; Sun, 13 Dec 2026 14:05:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=; b=OU5FrwkOyQIAkOSm
	VW3pawCePlpX3FuGj4ZLiM4RgYse5wOSHLexpH0Suz/i+xXuLN3lZX28vmRdEL+N
	NUPQ15LF8HgXsQ1J886chWQp+WtZTg5P2U6tmb3VU1v7jpEurk505ysvP3PdchKH
	sfVZEOwCo8DGBmkx97r0M7X+T/MGu265I51VPw8A+PHUzGDbJ2ZXUOZdZu4I7G0B
	CnGfvSVd6DAk2JtzCQt6q6cizXIJtj2gjrJEDjoZP1QB67OGsFV+zJVm3zWBVHzr
	du1ZwOvSbzLpn6iY1wHNifscyqbNvp4dvJuaGegSDsrOuvVjmdFvBAiibwAfYLC5
	UjE/zQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt2sk3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Sun, 13 Dec 2026 14:05:03 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3aed37745bcso1532912a91.1
        for <linux-mediatek@lists.infradead.org>; Sun, 13 Dec 2026 06:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797170703; x=1797775503; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=;
        b=YE2Qppx2z3vrfwwXdl8YPwdJbhNhKKOOmQewxcWLib/NETU0W4589rCW7P1r8TePQP
         kcQTQpTcXcWBlzYKD3hrKjh2mL6hsd4K0XhWgwYd8rZMoTavh255LdPr+b0K8Unk8KZf
         eDI6XExLdxYRMcw5G5ZzhfuqBz8hqPZLyqMjUIXS0M4DA4AWONbVb8hW/914KS33kJjB
         fnpRdO+HKeVxZRzT3gxUvOOL/TqK4L4jMQxSRBZAUYdZWVFwxhJbnDbZH6CoHBUCXIac
         00VqOBcfDLN0bsWHqjqpacSUpxDVJ7scP6xxZdmLw7AKKLAcCiWLRQSF0LYFotArcbFw
         p52Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170703; x=1797775503;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=;
        b=bv8zVeTKdTHokmkARcGEbSj+CSfZFsZYHodr36N3vxObdNlnWnvIkSfWO1AE0kQ/61
         w35eMGt9Z1wXSO6wIA+v5mGdLz8W4ZkxII03uwAAidLFJVH8eF94q6oVrkCTlH1PS2ud
         OkKfschLvXoahq2q1T2UwETweNOX8w3NdYCvIXThVVsrHLuYAjX9f8MB6Yn/cEaVTf2M
         2JoR7kA5YRkPg7HDA7DOqSklm8esNbTlYn+nr7Ey0+Br7XkfkZ7/ModckXCZZ84Ws3yJ
         wtnGfl4eog0XrxBnlr+7KZAH2pLPw6/TGAb71c3oBglFf59PGXI0rUFtC39JvuChlic0
         znkg==
X-Forwarded-Encrypted: i=1; AL+hErFYrvhG8kuTfMV0tCPBnoNJstqU6lQub8O179Bpcy6ppXUEJcP80Qo3phKeS4dK3c0aoBAGk9GVljTzj8A/Zg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGDccvMg+7kSJLmkJEDge0R0j2neRkR3oHfx1M93bvrMVGSv3Yh
	8Vh7YzUAwWTrL6C4uPa6BfyVQPOjPg+Hbe9gfh1FgH5Q3MuIBru6v4YxhoGbHpQExOlgpZhaaDm
	BDxNTf3NWw5qluhCH4oGZn5KPJE7TPsOQeMv1nkmsf1+ykjnmnVLfhKOmd5ZFYrwyCcP/LaJ9gT
	I=
X-Gm-Gg: AZFdTZcbm7VOYxTYKCbzACMCIkbJHMOYdd+RMmTB+CvuxtzA24rNrTu9QeEGbr/opgy
	4F1Md90TME+UjqebHU+sSrM31noa9fs63gmhZzXNMsYStSVUvJhfbAoz6MXEbp0IIRYcRydQuDW
	qvOswgvVqm6wrJrGj8b0TfmgokYGx4Ct3kiIVFEukaiSEDkuwYtdVM6cMd5WWFLCAODxJxbaszn
	ZviXll0XdmRcTlxyebhCYg7spGNKAiFIj2hg9kbRitzROR/OM0kp58ZN8zKT66cXX+vs+fpisRi
	lIAjDKC6gTlK/vQJFY7tmxXRlEKTPs2hOetNV8u6Fxk1c5r/u+mZYvqcZA/Hexx/0jb1ZRkPS2O
	cpYw7Vkzp/g7H5cb5Prrg6vZ/FxP1UzLFbnn32Z3SoqpIjPEmoq2QWFlanREKIh0Mu9ozdcPuyS
	d6GVMaBjBlcjNtqRdZQzrM7OFVKxTVSLg=
X-Received: by 2002:a17:90b:528e:b0:3ac:36c7:c144 with SMTP id 98e67ed59e1d1-3b8dd7821b3mr2639315a91.28.1797170703206;
        Sun, 13 Dec 2026 06:05:03 -0800 (PST)
X-Received: by 2002:a17:90b:528e:b0:3ac:36c7:c144 with SMTP id 98e67ed59e1d1-3b8dd7821b3mr2639293a91.28.1797170702723;
        Sun, 13 Dec 2026 06:05:02 -0800 (PST)
Received: from [10.133.33.27] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc40ce49sm7225011a91.3.2026.12.13.06.04.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 06:05:02 -0800 (PST)
Message-ID: <0b7991b8-cfb0-4c90-8cb1-65c4b379bcb5@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 22:04:56 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dt-bindings: cpufreq: mediatek-hw: Allow three
 performance domains
To: venkat.yadlapati@yahoo.com, "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Hector Yuan <hector.yuan@mediatek.com>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1ea60f cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=c92rfblmAAAA:8 a=CjxXgO3LAAAA:8 a=z_KsGiDwOmaPx3t-o38A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1NCBTYWx0ZWRfX0sYw14a+Th/E
 AmX0lVH765VMcunys91MEjlO86SYfLcSX3EW7yWGU2qJjF/reUGK+Liunyy5KcwaA+u3vbL+hu5
 GNEy0OIPGbIrHWCcc0EYdQIM5aGN0T5y/0pOyEd3fuHAwgogXXKcjiMl3b8TzLTmBcVoSSzDJHq
 IxEJdL9FwMKlf5eX880IYRfyMwtD5m8IVoS+Ue9JOmbVoepFrvVkFjTrBplgZXpsE9dY6jLvPv8
 QZQ0/d8uVzoIFcK0x6Fq6703QHCFqLw5t/0BfB20fnsBgjzFZEoiMmoWuCFda4exrwLBd0Dgepd
 d7iyO2IvVt+EUrAIQQwkDGhpaiHJP4GU67AeZzOJ2mC8HVCUlNjBShkEp4Ldh3bCIoMRA1a/Pua
 wxpMB3vSXNtwAV8/5TfYPciavPUEqb3xCdpSkLJyal1AYuQHfzC7OsrFZYmONMJ2HgvOC7/7uk5
 3ShU8n9M70iV+dSwGyw==
X-Proofpoint-GUID: ls07cpbnIDmP-Yhc1W9B7RkBCWGf41om
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1NCBTYWx0ZWRfX+ffWbVHnSVGd
 RUjINsYNtHbXrJMJ9CtXYiz4PD0rrTlwsrJvplHND8Uj4WSVjV482RbGK+sSymoM6b7qk55BcwK
 nwZcMcuzDUSfCBVhRtziOYLEufE6vC8=
X-Proofpoint-ORIG-GUID: ls07cpbnIDmP-Yhc1W9B7RkBCWGf41om
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130054
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_060504_470994_9BE274F2 
X-CRM114-Status: GOOD (  18.51  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/2026 4:33 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The MT6983 (Dimensity 9000) has three CPU clusters, Cortex-A510,
> Cortex-A710 and Cortex-X2, each with its own frequency domain and its
> own register range in the CPUFREQ hardware.
> 
> Raise the maximum number of register ranges to three.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>   Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml b/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
> index d0aecde2b89b..3cb32c1a84b8 100644
> --- a/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
> +++ b/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
> @@ -20,7 +20,7 @@ properties:
>   
>     reg:
>       minItems: 1
> -    maxItems: 2
> +    maxItems: 3

Sashiko's comment on the compatible makes sense to me; could you
please take a look?

https://sashiko.dev/#/patchset/20261213-aries-cpufreq-v1-1-301f6418863a%40yahoo.com


>       description:
>         Addresses and sizes for the memory of the HW bases in
>         each frequency domain. Each entry corresponds to
> 
> ---
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> change-id: 20261213-aries-cpufreq-f682ba45381c
> 
> Best regards,
> --
> Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> 


-- 
Thx and BRs,
Zhongqiu Han

