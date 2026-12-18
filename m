Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EFC7606A32D
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 09:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qx7iJBMd;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lI3m+g7m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kyuy0jZ9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pz1lCz6ozRz+uoMI2W6ejIPPfAVYB6sjZiHDHDpLb1A=; b=qx7iJBMdxcZfIc
	FwehEWOnQiDkSFLfOX5GMEHmIDoV9uelDMVmV1+x7nnkZ0MmLrTRnDaPBWBdQv9F/CXj8ays2k74n
	dsQce5cdGLFDmi/Q9jvyAip91m5aoqNe6OX/bfbz7EDwyEluzSE8PgtXLBCeA0eiq6wX3IXt77EgO
	SFcwHl4UpcpRHOg15ieLGAez6XON3nRANJ/TucqJJ8X7DFPgb2sOk1yo8Ldudxkq19L1bv/pBKkxz
	zzj09dRaf09wz4RhIoUKPq6lxxJRSF0TIVj1zImYi1o/3uqKUwhSiqZHGszZLBG/Q1Wzki2sSkqHK
	dcIcRZhqlITucqTpUqHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU4X-00000001lhT-1HPX;
	Fri, 18 Dec 2026 09:16:28 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU4L-00000001lg2-3AbR
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 09:16:15 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QFZ81472715
	for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 09:16:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pz1lCz6ozRz+uoMI2W6ejIPPfAVYB6sjZiHDHDpLb1A=; b=lI3m+g7m50wVZBE6
	OBWI3bfzwNT9e6PxsT0pD2HmBKmtTKQxgTt/wntTvJAr8KHCW5jazTzl2BZv5EN6
	NFJYBzX6Ey87AuROINXaq5ju/Zi/lZuLs/6+diKwMFsV9K+4lh91uqjxvhuIzeFB
	ES/lSABiUPhjhNi2eBTVruOsCmh8TiOiLfCrXbeMKc754jLhRkT6shexFj8FRoQl
	kTxigOX3gAzmpsLMoQrzf8gKnV2hxW+GqhnBdXtfxflfdU57Tvlvm/6juiIwOyza
	lChlD8KCsY9v3tB0wgJT2FIhjQ6fFl4sk0tkHfjBoz4zekRS3Yt5kx52n0vIS0Zk
	fkEJvA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59hk4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 09:16:05 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-530cd3dff25so3706481cf.0
        for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 01:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585364; x=1798190164; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pz1lCz6ozRz+uoMI2W6ejIPPfAVYB6sjZiHDHDpLb1A=;
        b=Kyuy0jZ9qYXFJ89iYmBsGtsMSsFNGzyTY2dgeWY6mGvBVN54w6tfemk0JkikNuwmAb
         xDGQBZ53mEJ7Ap6gtfKajXodMYL2GvP55JE40sWGJwz4to7u/EwIcHJ+z9kxEwfaMGpz
         HoAfig03mp+SfmscxxawjZ5+ZWFmIXZ1IGGl26irwWLEfsWdlM+C5lxMB8s30hv2korh
         Tp98SXMdLxXP4W2gTdEyY9YO7wKPfS+FSp4SR3RRWHPXdu6yweEmpecTNUA6C4UVPPgQ
         SGHsZRIgu67k6s1RFCNW5Ex7nrtA7MTkxson6qATQh0uunTJFnF9+OZBm4BuGBeCZXpa
         nHYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585364; x=1798190164;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pz1lCz6ozRz+uoMI2W6ejIPPfAVYB6sjZiHDHDpLb1A=;
        b=tqdD09U4ynEWCtEmWOjLnw20Q2ZW2yRebOAve5GUu+WEByneHoxVN6ExW87gnO5ASX
         QSDRwuTy7eeiMKRuK0+Acqr8K00zb4M7UTxQKhKgl/4ENM2sGMinAQVOOD8VSlqHhppS
         N5N1Oz6F3Qcj5QMOrna1HDIS53XX+YkmqxrXpEMk8yc754zHy+Im4GF/vJgOH5M0XqBV
         QIiye6QAbsb9e6ifznuZvz0oTGM2EAkjdfN1u/VEwQxoVQZ8lTePYbc2KeXjxVF2D4yv
         Isu83Sf3gaVfX5eh3pOCo+u8fhPKZOE0tqWRFbH8BGAGxmT845nrYdczeM6Xc1hu4gIz
         BedA==
X-Forwarded-Encrypted: i=1; AL+hErFIz9YvLHUthqx5ZsD1CsUDY4OXkyUi3AHyALGQHChXDwwr6KKx6rLb4DWOWHEEyb7oimM8xlmROdjNIFCH6A==@lists.infradead.org
X-Gm-Message-State: AB4q+uF/8t4c1p0RFENkmxX9OWkcayjtbjGiFj0/+F22fDe69F2W/tUd
	C++BUGvNAxoc1prcxPd7zcmW7GhxNZw2ftOipS+su0TxyWNOOU2yx4rMcamFetjw4GuB6WfEEd5
	FUdo2TIaK4AgHRkMwGcqbXC70Z9RxyM/MMae8bU6GF71TO0DKXSyz/rjuJf9zyOmog/s4lIst+/
	c=
X-Gm-Gg: AZFdTZc58jnysQW9TtKzWRjj+0cjTG2hU+OA1xkXOUvNOyYcQpBHMsDRFzgy38SsePX
	VHx0Nppfkb+5ogZnwcOD3d/NBFqpgBIVAtPQ2C+O4flnWQYYLsUIzp3sIIVgQvuiHUobpHA4ift
	2FT7tpdrVg+Itsu80UV3Boo6+ovtqmkjCl/xIzfYFY2HKx58hk4+obNAlQunAvR0PgSiT3kocJB
	fvchj+9hFtn3RuL2azcZKwDOpjGqzx39DKwghy3/pxBu5yNDUSC5MJDeTk4GOOYfKJINaS1Vlzs
	AYmF/+CF95TIIzqFlNCCkpRZJg/SMpb3vutyr7Ir5AwRma4zFZOGPPUH6rpe+rWhXLz5s8Xvjtf
	zHtfXfCv2y6iguT7vDyPVYUrKIGHv9zyAIezxM2eUKv9vhn8a/mQkM0UEGZDBp4utuEoQNhA1ho
	v6i9BS1Q==
X-Received: by 2002:a05:622a:a8c1:10b0:560:25fb:d98a with SMTP id d75a77b69052e-56050881af6mr78482371cf.2.1797585364221;
        Fri, 18 Dec 2026 01:16:04 -0800 (PST)
X-Received: by 2002:a05:622a:a8c1:10b0:560:25fb:d98a with SMTP id d75a77b69052e-56050881af6mr78482011cf.2.1797585363829;
        Fri, 18 Dec 2026 01:16:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb55f0f2adsm1457104a12.32.2026.12.18.01.15.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:16:02 -0800 (PST)
Message-ID: <6e6bcafe-8b62-4844-adc3-86e0d1f42b46@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:15:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 02/11] thunderbolt: Internalize non-MSI-X interrupt
 request and work in NHI core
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
 <20261218061406.2269472-3-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218061406.2269472-3-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXyGXaeeuESQTQ
 5hT4dDTwrEfcVjrSIvh3vmD1IrMnAhMVNcoioOJmYyG4C7m0iAgrmbxrfSMg2+qi2SEDV7dxaIq
 ge7/DsFmAVz/mzj5bn1BPrz2Q1Ek1wZ5oO5JzpxsCTX+S/2NR4HltYBNPr1YWCXo1nN0xozItuF
 tWJF4agBIZLXZzK+VG7uajtGXfnTBiIougWPcAlAYZ0iF52Bvh2ywJfcN1w337tFRwW3qB+0OTf
 1axq0jiMU+teJ8cn8gHY7y1s4l0r9LECi9NjGRFtuqTz5pZKzE37WfeKnZZNy4/8QAGodx1FT8t
 cyasudXXBgtIZZCXfDKxkvRrEGa02FAxpjikm7oLNvl3Ks+oZQQVLVYmEZy2PIxjh5EcZY7TRIM
 uu0na29GvdSat3HvMFCF2qjxvv0SXH37iTlGPKgN5I+QjPr8JBVeVubC5UDjYzM3kz1WsxrGZep
 HV/sf+Hm7qIZh1QzODw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX05pdxZH752QC
 31irAodLbflQsh7lR+YA3aJWB8i1fhiu/ih9pf/bklhrYJgVNlV0EH50oQ9W9l6cmjrpVI4Mdr6
 BI+3Hv0a3aCElFITbDMghMqsFEta4AU=
X-Proofpoint-ORIG-GUID: UVCIwlE-1XB-zB3bZGDFmYidv-IWqEXE
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24f9d5 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=tT3uqtBeoT4Dnah8c6wA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: UVCIwlE-1XB-zB3bZGDFmYidv-IWqEXE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_011614_471382_DB014AC9 
X-CRM114-Status: GOOD (  13.93  )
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
> Currently, the primary interrupt request and work initialization are
> handled inside the backend PCIe driver (pci.c), requiring nhi_msi(),
> nhi_interrupt_work(), and nhi_disable_interrupts() to be exposed in
> nhi.h, and requiring struct tb_nhi_ops to provide an .init_interrupts
> hook.
> 
> Since the interrupt work and ISR only interact with NHI core rings and
> locks, they can be made entirely private to nhi.c. Backend drivers only
> need to discover and provide the IRQ number in struct tb_nhi.
> 
> Move the non-MSI-X interrupt handling into the NHI core, drop the
> .init_interrupts callback from struct tb_nhi_ops, and clean up the
> declarations in nhi.h.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

[...]

> -	res = nhi->ops->init_interrupts(nhi);
> -	if (res)
> -		return dev_err_probe(dev, res, "cannot enable interrupts, aborting\n");
> +	if (nhi->irq > 0) {
> +		res = devm_request_irq(dev, nhi->irq, nhi_isr, IRQF_NO_SUSPEND,
> +				       "thunderbolt", nhi);
> +		if (res)
> +			return res;

Nit: this is now silent

otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad


