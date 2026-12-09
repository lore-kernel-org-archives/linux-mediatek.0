Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABC0606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 09:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L/vhYMdZ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kexDOGpy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=crq58tKg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=M0dsbSDtUAVEa7Ftohe3ontNMYW/K9Cztee1iVbWy9o=; b=L/vhYMdZUqy889
	hb5qYoRT0dyG6iysbdC7uqDbGrd3o86v/O1/7uG+drEWPhT1RW2Xk34EbFhby3WggBuOu+8axWsSv
	rNrjOGlYsQJ2ZWAxnBZ97Wa7nnH9p3I528mm36k/j560knlUADcObeAS79fHnwinky+wAWJ7jQQQX
	84AlSznrHG1RO9sp6oopEbHvVmiSpYRFGKg+8IyxEfqx00h5foX2hXuPArFCr+XhRNGXsxTPyTNBj
	9liUEt6y/vsYOKhPChQoz9y/3QCPIEpCeMh1w+nsR7YB0y2ERUjAxm/8zfLg3XPYGW+MEpE8EkKZ9
	1fSrjrJqXHRyPH9+Bi+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE3I-0000000BP1h-3lXF;
	Wed, 09 Dec 2026 09:33:32 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE2B-0000000BOlv-2iDL
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 09:33:15 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a9lq1842196
	for <linux-mediatek@lists.infradead.org>; Wed, 9 Dec 2026 09:32:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M0dsbSDtUAVEa7Ftohe3ontNMYW/K9Cztee1iVbWy9o=; b=kexDOGpyY7/fW6c3
	VcqZLP3Ah/x7cRIRHcGOYskloWNDRn6rnYHzzNriKLBAd9NUVdhkVU8mdXvo3OFt
	Nh4MQ0yCwsQzPfwiVvlhW3/gMz1eIr/H8kreFGVoPq45e4KjuU9i3LWY5Q5BFJAU
	WYkLRdN+Gb09wiWkHdDBayZ8JmNTfYZwg7xYoz5OT1xReju9KMFtM2Z9Ku9+95Y6
	A4drLDjwI//W393twN8L6STpZG+nGgbdxSvN0HPU1TtPc+Jl83dBd2uT4ZVRlmyD
	8bP9TmHKOmdMfJ/0lsZxp5C7jn/7xlh69wTXoMGaMYWfJGIt7fbWP9mbcMTCUcfw
	QwEoZg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtchgup-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 09:32:22 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2d54356fso1835011cf.1
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 01:32:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808742; x=1797413542; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M0dsbSDtUAVEa7Ftohe3ontNMYW/K9Cztee1iVbWy9o=;
        b=crq58tKgCwNDwPZHlE/YaEX0ZzzSnCz1HhzALiIj+qBspAWWl+m2cYPODeaakjo457
         anNqQw5b8wqNQjNmwCEUO3mBGqFMpjIpnPErQgeg6aH3VDgzQ9hdNdmn/GmuHQWSuujj
         io2CsZB1TXkoXw2qscpNYdzqDfcrmDE6bRz96C/YhaJ2d/W5GOHjv8KOnobb+4lxPo6Y
         S2EeHs/n6z/6CjcA/QOrjqMc9H16XtLK+H8Bools8q+kpjkDz5e8qJyX9Gd3LA4KMPgY
         lE5GImPc9h9U+f9M7nwOiSA1zDZonTFOZQWTves10a40OViplVEYXewiRi5EV31wFh9F
         cqkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808742; x=1797413542;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M0dsbSDtUAVEa7Ftohe3ontNMYW/K9Cztee1iVbWy9o=;
        b=Xr7YVdIKnK8CrUohosa45HZIqC96lRpi6kBpNuHu/AFUNp5hOsg6N4MQCLicIklUdq
         F3hrt6KuyB9KROizwtJGBtn05lMEw64fWa0Y398r7aYYeatkQZ9+hwB0PrMnHWwgzFCq
         9Q9PQ/nY3EXGnKtv9iXOS8WW2/ZvzOsZuNvjc9Wvp+D9gU/IvmeDh4CuUMtmhAYj+HCN
         CkMdaiVAaM+LdV7xjn9U9s94qboSATmR1RAgeq40yYngIR3qh2GdNjIaQHqCvX8Mci8c
         BCO3ROHcCdqhd0waPOFbkzKyVLsKKJWC4FYEmwi9ZBP4Jy6xWN/MOTqtfRsARFFX5gXO
         TRzA==
X-Forwarded-Encrypted: i=1; AL+hErHFGA8LUxl1UstshjPbqz0m5I7+loxY3Y/BmWIU4momas3n5c6cW7r6cEtBdLh0vih/MFNseen8CB7G0xUFIw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+jch+JzWYHJNskYDqGkv95bQDOpADOqHcFL1+hcO3s0PVzaJDa
	ydvUOaCF0JhA0geZhFZTlTfYHRZcwiPo6btExqxYRGvAN7x6TtUIAHNQyhseUnxT2WWAR2vMYL9
	uXcXE7MVWvNmCxm4+0cAp8HqaoaexIJ4QCunG2lESibSXGzB3qKPHVJZtWSQ4C/QHUTCnhJ48wB
	WtPkbKIuk=
X-Gm-Gg: AZFdTZeskZ6EfsFf7Hust3PXWTqzqiWSE6wPSIhjyoZI0jaAvxGF7EchN+lgWVXl465
	x8yryj7bm2Po/J9gho7vztxmWxTAlq4sYAi3IcRrVt/FTeOYjwM8HvQtobJpxSmONLj8184fS88
	Ctxe527Ur540lCEF84P53eXaDC/DILpl8BadKSJR+pZ1gjZtJtdnoJ+WyzwHcfs2tQ/7tPPApDL
	3rz+5bmsJ0h7WajP9p0GIMc3KROOoq7WYE4IhJoPG0yQMSoAuuN9fE8L9oxgDUVGEOwoVK9pwuy
	+yvfTcfQZdlsCO39uI32UcxQSXBKJGsKaf7anlQ/Ufmb6HMfPTCTtuurg27D96+TEDdtF2+r3Ja
	nbQD1hBqW+DXsUPlSfY1Ygae4u/qgdo5wtw3/6VpnrY+tHq8RodUxZp6OAS4hhj3f+ZkI6w==
X-Received: by 2002:a05:622a:8445:10b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e7da7f031mr24513681cf.5.1796808741893;
        Wed, 09 Dec 2026 01:32:21 -0800 (PST)
X-Received: by 2002:a05:622a:8445:10b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e7da7f031mr24513431cf.5.1796808741327;
        Wed, 09 Dec 2026 01:32:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798102csm63387766b.3.2026.12.09.01.32.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:32:20 -0800 (PST)
Message-ID: <3fc9df5f-4d07-4164-bbf0-130ce702f741@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:32:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 08/14] thunderbolt: Decouple ICM probe from NHI core
 via .select_cm hook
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
 <20261205083342.4009278-9-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-9-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: x0-qyFA0ZssHzq2vZJGHsGUa_UVzSXtU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX+6u8zt396T4V
 pLnbjMi/KzyQaHy7f+ElroG0rY5Mm4UIn5gt1VArf0RnK3qrw/r4Y0YdNGyX/RAE0dxXqCEg3+z
 v3W5JpMC+Ur7b81pVDaBAUked1F3x6U=
X-Proofpoint-GUID: x0-qyFA0ZssHzq2vZJGHsGUa_UVzSXtU
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b192026 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=mpaa-ttXAAAA:8 a=HsnXUB6LjxI_zG1muzUA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX5oMa4zXQ2ayQ
 i9uiL9iOeqNImzfaoqfZsUPTqbo0NBa95vaeMdRriAgSuWxFJdT2d2oYfivZZjQaJmJw3W+HSKV
 AFjb6MY8KEDr9OQSOQamIim2FEraJY0OwYw8jD5aZnm+QbYfr8g6cTlKFNA40XQHkEQ03jjX47G
 7MGa0C9f8EUg9+rZ/o4W+QCDuz35PDYabYW4lieCFpAz0cogzgHZW3Ma+kagEcrTurINXvgQVYY
 Ge9H+2pbE2s94Lt/KkY7v32NLz383ERCOPdBhs11i+fHoT/49WNhB3hN52Xw7L5BXQ7AozP6oL1
 bzmPh8rQz/FYs5d0yvCWQ/up4mDAQvnv3HiaMJ5HK33SOJQuuTqHyF1kOXua46ByGgGQ+B+7KAp
 o2WiXtI161GySIUfH60Dk8SBby26BQl4qbgKeeuWB+nD7hGUesN2Hvq/oUUZ0cLM3gioTdWx/1w
 kBKyaAlYHnyzBTKWctw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_013246_584112_15991CE5 
X-CRM114-Status: GOOD (  12.80  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> Currently, nhi_select_cm() in nhi.c directly invokes icm_probe() when
> operating in non-native ACPI mode. This tightly couples the generic NHI
> core with the Intel Connection Manager (ICM), which is specific to PCIe
> controllers.
> 
> To allow the NHI core to support non-PCIe platform devices (which only
> use software CM) and to cleanly decouple ICM from the core framework,
> introduce an optional .select_cm() callback to struct tb_nhi_ops.
> 
> Move the icm_probe() call into pci.c as nhi_pci_select_cm(). Non-PCIe
> drivers can omit this hook to automatically use the standard software
> connection manager.
> 
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>

This tag chain doesn't make sense as-is, either take authorship and
drop my tag, or keep authorship and the sign-off. This is a
borderline mechanical change so I don't mind either way

in any case

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

