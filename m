Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2891F606A32E
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 09:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hOev0+VM;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cz57CAMX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bvsRvhMg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZZFxd4s8Ihp+YZ8LlUfcNEKEs1D2hZKYHGOdG+6OkRA=; b=hOev0+VM4K6NKD
	SdxhDcubGKnvXG5i64kcfPuhoD79cms9q4S6g8Vl4BaxAww1IDXceSozhtGJrGROPDTFxr7TOIQnp
	IixaoChltR9ue2WDafC3RdwnSzIfNMcRKPcjT1nZoJ/qTviAEqcneTv6M7dTCTBJjJGpGxHsUY2FE
	sH4arQCl4lfoHmNdLDXqX+E3FpVBmwZdcbZ1UrcWdMdP2LLaCp+HrG+5Q/dg3f8hGciVo/nYmC5gI
	DyebkCY/RMEqyoEy3TPDAipUGQAThxImGjtpRMdJfaFs8/S0xcJSqx7QFez9beX0iqrNkcnzFVfGz
	3K45XCJvWtrlgYAx7SmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUMG-00000001qhJ-3fFF;
	Fri, 18 Dec 2026 09:34:36 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUMD-00000001qfB-31av
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 09:34:35 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PtgM2852082
	for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 09:34:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZZFxd4s8Ihp+YZ8LlUfcNEKEs1D2hZKYHGOdG+6OkRA=; b=cz57CAMXl0RMor1U
	g0BS+LOT79pGYais1unXh9fMeZB//RuFdBnjmgiIxCpfJeXtXVTV6BwZjofYaYgO
	8NrMlyqKVZgwSwaPwJB/V/7IVaLaPMHBHuNQaSHUNP/QQfLVYCu7W3q53imiwR5D
	ncq2aghpAerw4CogN6N01PqM2SemvIgWDzwZirncTBDniuZLJNa+s3Jg+2V3gwFU
	uXx81XfHiDnlmsH427XsEso1eWIZbd2sBCfJA37ylDwuwN/bLQxzzj+4akxBXL8Q
	N6FPS4NbMe3ElsIY+RhZHCUjFrw1r8bOv4y3rt/XDjREI8i0E8UlZNWaH/Dod+U8
	1hb+xg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8r2k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 09:34:32 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-943fffbc5dbso39511785a.0
        for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 01:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797586472; x=1798191272; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZZFxd4s8Ihp+YZ8LlUfcNEKEs1D2hZKYHGOdG+6OkRA=;
        b=bvsRvhMgUiWjQoTqY5wHgj5EM886ZHjiMozA+8aW8unfNxHXmONA/ZqzKB2w7zuRJT
         NxMNYHbJQzJA6P1xvtcgt5Yd1NZUMWfmMRUi+T7JXNnS2JUSFYwmzQMUy4fQQAyyiZa2
         7ZxZKsi4iEFuCFsiND2pgwEz+2JXW2mDr/Uw4+FbXL9MA3Oty17eAPvsM9sj3XUZWfSE
         qBAIBxQJn2m2NLJ9/eZC+yaWtAGqS83KZ5HBdvap/81WGDrRhNfFNbXemrcfYuvDoYPH
         I+ugGHcW9IiUHncQORbFhur1r/aSLzmeDwxjd2f39kf3YlNQawm9GPgLiztMXB5eGofq
         MnhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586472; x=1798191272;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZZFxd4s8Ihp+YZ8LlUfcNEKEs1D2hZKYHGOdG+6OkRA=;
        b=grmY2gzOZ/7WxKVgxaRi6mktU/HWNu+4Ay03uR/Q7syPpBaREgD3Qsx3zHbEUCo9R9
         N6b/hZh26ZO+jvJDbdtotySWEgKH8qdzim9U9HKaMSMT5PEI7iPhsihilAyank+l0Riq
         9c1m51h4SvKu3agv986CClqUXTeeFoSIJY/DAQ6FuQru8bSETLyj9Ewyf9lFElqnWwHH
         ywx3YTc+SckC2VONqVuTCDVlstRp7X6wmRoumSvayHHVPRH7uK5S2yYfw23NvNHpXfPO
         OwHx07bv07q5OGaf0+k7VGZ5O71Z0Lfp6hN9a1mZwa4wFYSnnhSBLS/G9byHc3T/2ytZ
         cSfw==
X-Forwarded-Encrypted: i=1; AL+hErGJoG1EdpMUL1QPxFI1h89NmhyNnb1J9bVcKD2WqQh2ZpaHCDvW0KpPKwtFG0IY+1tPrP50FIyCw+3/J609uA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEOTAUUKY7iH5EMj21oDHItrn2ld0Rl0DPXGsGexvmEMMr2Ww4R
	u+gEA4W+bbra+GeQzIPfdc2/squQ9Rb7Uf2K92By7S0wngHgBgoypI0F6EM/Oj47+vjmlEjhe2E
	XnJ4Ybm+dlZb8gH3NjErCY+d2mGxRZCYiN2MhXpdQEzqGCHRsU0BiRKhXLI1EcMhlGvgHuGcwVY
	s=
X-Gm-Gg: AZFdTZfs55/VEGlrLKQTgf/jofHTFYAK+2kTXIqoPmN2aCo51scDyXMZ/9O757pD6ah
	YNt4wwzLJpNGEffV8VDpcxu5hG5CDxL0ZTuq3gaMDzCv0++M+BEz/wxO1B/Y+6zle2octuXyFlM
	Q8yl5OMdcWAUHbJyH2VJ222tnsXKtVnRrpCPZ+d+fQjLM2d+uY+KpuYTTCtQKpLqUeYKLEA8QFu
	HarHZJxEDZPuNJP1GFMMoTkOHE5F3GwLZwJ1dRnZs03gK2NPqIq1zl40u5RmLOaP8Ql3SurjNYc
	yC3jeBZF0TUXNvvAQYk+Bk8P3MzjJosm6fXlsolH3ukF/NcsQB5L2Fc7Dxdpaeqp8wp6qlVJUNM
	3BJjzQvrJ37N5JJ6EASRYtFaoO+HUcvCIBfazWKCccnPlJ1hQDYktl+4AMAtQmaiyIqqynq+VIr
	jTCVOgHg==
X-Received: by 2002:a05:620a:2149:b0:94e:49e3:b32e with SMTP id af79cd13be357-94f11d0f3b6mr849226985a.3.1797586471916;
        Fri, 18 Dec 2026 01:34:31 -0800 (PST)
X-Received: by 2002:a05:620a:2149:b0:94e:49e3:b32e with SMTP id af79cd13be357-94f11d0f3b6mr849220785a.3.1797586471002;
        Fri, 18 Dec 2026 01:34:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c77fb58esm28804966b.47.2026.12.18.01.34.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:34:30 -0800 (PST)
Message-ID: <3d3f0b68-47b1-47eb-8021-20d9853f9553@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:34:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 04/11] thunderbolt: Walk router subtree for
 rpm_complete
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
References: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
 <20261218061406.2269472-5-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218061406.2269472-5-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: G20PyRKQlyRE6koGNYXh-Cm4eOF7tyFB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfXwq6ET0n+6zcy
 gZl7MHKKWu8K2UczrGacQOn24XiwDsiq+Kk8d7hT5RGP34IPKQEw2OAObjFR+D3k6DyBfu2MD+N
 L7IGCCNqTI7LYKRIKR4m1haYH/zV5oM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX6YVpx0spKhdp
 TB1o5jBTtEo9sDGqTPB4zfAS/cMHEV33UJUS7qdz66vKIK7HFuAmJ2lJlx43TaMSRH+E3jaKofH
 Gqxxxwd5eh+z4M02aywecQ48F+arZZXHPdXoMcsuPdj/QqJ2dQX8zI2/0eh8JjPWPTzUAV0jnwO
 UhB915cSU7XWRYLqcC+RWgWTq898hKyYNAgJR4cZtmWHCzdRMpj9Rhwcy7QHr0NupkKarVQL9ia
 kQ/kLHjQm2gqqlhDZdtNIFNV6+0xQv4yUfUi6Et05ey5cugDpO6lfAn6FFoUFUYr+7SqKknetmd
 zKWnAZKxL4X5HcqIWxvITggVg7+gg4Ju8Va37zjXNISeiHSexMzJ4vToyjBKIHx7PIqXqgI42vm
 t86J4yOg9qcao4E4ZTkAYgGOImnjKfzt65+2d+aKkMKVswBvCSs3YELwUS68BZMp5dr0qiGEjve
 EO6n/OfiaV8p/LYxKcg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b24fe28 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=PQ7mStBXhqnSbPZw6d8A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: G20PyRKQlyRE6koGNYXh-Cm4eOF7tyFB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_013433_889628_B86B773B 
X-CRM114-Status: GOOD (  12.27  )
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 7:13 AM, Chunfeng Yun wrote:
> Currently, remove_unplugged_switch() in icm.c traverses all devices on
> the bus using bus_for_each_dev(&tb_bus_type, ...) to signal rpm_complete
> before calling tb_switch_remove().
> 
> This global bus walk has two drawbacks:
> 1. It traverses all devices registered after the switch on the bus rather
>    than specifically targeting the child routers in the subtree being
>    removed.
> 2. It creates a direct dependency on struct bus_type tb_bus_type in
>    icm.c, which would require exporting tb_bus_type when icm.c is
>    modularized into a separate driver.
> 
> Update complete_rpm() in icm.c to recursively traverse child routers
> directly via tb_switch_for_each_port() and tb_port_has_remote(), matching
> the pattern used by icm_unplug_children() and tb_switch_remove().
> 
> This eliminates the bus traversal and drops the tb_bus_type dependency
> from icm.c. In addition, since tb_bus_type is now strictly private to
> the driver, move its declaration from the public
> include/linux/thunderbolt.h to the private tb.h header.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

