Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED2A9606A680
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 09:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H7tT379D;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jwDKh+jA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jk8nKSeN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T3GpRC5rtyZX/04aqIsgXF+abZpc1Jcw7pdxfR+D3/g=; b=H7tT379DTPLtpu
	vUkB75kHanZkL3F0YqDoRJFEldIKGKkH4Q2h9K3qWSZmrkP5f64am+3jvzwee51XMjLRu8VKiZmPE
	BG0Wg4JRNoHysnD3StTFAfKui6LLsoHzg7qBI9Si3hYhdCoEYX3Idplrbks7MPIYlm8SMLET67BE9
	csskARV5UNr8LPyEqOSi5Kv8DYAUZgir3WSKC+Bg8QDx1EF/raTfK1j5H28a3Yq8KTlZ/Ho6wzKap
	A0YH5a27hkiW2MZnYqyeUA9Dofieou39WBbkcanouHI9Uv37t8r8/4KBaAhl3fxHQike/ZjOcaYLt
	3LEClqC9DZtsdM0z2Ahg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUP7-00000001rKy-2GqC;
	Fri, 18 Dec 2026 09:37:33 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUOe-00000001r79-2a9N
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 09:37:17 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PrfR1844128
	for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 09:37:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T3GpRC5rtyZX/04aqIsgXF+abZpc1Jcw7pdxfR+D3/g=; b=jwDKh+jA+UCbAEkV
	pyU7LcQq5btm6cerK3XLfRaHPm6oYCGd3AjauE15x9NsGjapcBvw9EyaI6OhFfTO
	WXlOUdCnoU13sa593qsR7ubzbBer+niqAZFMNRMkp9gmlMurGJHO2Kh6emb72bmn
	L1/Vr/5rtSdJwoX8uNzYsyMoDFOf5+Y+CWT7YeDzVx1oq1CDYP8HjkjXZjmFksgB
	3AZjH8KYND8iBbHJkAmZ4PbLWmAK1uwD9QSM+ZM48O8PB/elDwLxCNuSzeUAKKs1
	tFvFloz2i4zxEq3QHSZWC7XTL3TJD7GO2O73o87v12RCQrql/3+BcvtQ3WxU+Eaa
	tHA9vQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0ss6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 09:37:03 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-56033a7dc23so3336581cf.3
        for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 01:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797586623; x=1798191423; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T3GpRC5rtyZX/04aqIsgXF+abZpc1Jcw7pdxfR+D3/g=;
        b=Jk8nKSeNsAH7iO4dx3dtoGfJt3fmRAmUordDHKn1yGDLb5BrVaouk+jqENuQSL/pS5
         tgf5Zbp5EX9Z1Y4L4JAZrIBfnfe24YabLXTL1T2Oj33xSduVjcTr0MmgU8sp4snDsGQf
         6RUc0suYqJSCk969KwBIF7AK0p5lKKUKS+X1oILaFPQmTjiLCWau/MaGvPo1j4K6FIp8
         8pYUmLy6g8fkWRkyWrtEeRUKIuyhn4NhLPQDE076Kj0ADvTD+HfZNIvE2W/0Pw4X57js
         knnMbh0NVwIB5ju4mw17dJX6UT/lQi5vemF1A+ZBozjvbcoaZPZpOvuWmTUrXFXCFZ40
         ExBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586623; x=1798191423;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T3GpRC5rtyZX/04aqIsgXF+abZpc1Jcw7pdxfR+D3/g=;
        b=M6+B0dGFQgiL3R/Aaqz9/yR7gZwdfnw438tAxaOHqg0A5fnJ3JEL0Lbw9/q9Mr4BMb
         qp2f66k0QWLhlKSrlOos3hGHRAgHD3ziohe+iB867w4WEWTBIXXLsfmzapLroGQD2h45
         qW3cnMWzvE1c6nr4V+5Bes3ncCs5nIYtbrdkPDE1WIxknzqtKvp2HXGKBHddz6UdmjLD
         5SOm9EwwWuraUsNacqhDFXL+0QhxDn8lE/UDiw6f6nnRvbTWV3Xf3MIJKEBpyULAVD8b
         +qoBCCeXyo+ToApxR1JSBidmMnY/Q6RmbbNoCXwFWuDQaAypZ6Aa6ZhoFl5lbPSZnwiQ
         0EYQ==
X-Forwarded-Encrypted: i=1; AL+hErHyIDlyPshiVi5OvAqFRVY7Ui2UvANXiZ9oCY/PIM9kpGut9voVL/Fa+jSfkWvwZ+rCc1hXnEdSBZB3qD8Zxw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHx+7uLHnM8rFhmwuszXEZJFRU0wY8u15x65oqjV5n8uuvKFOGC
	ndDkB9FB3Iq/4/WG+sgS0Njhz4D8OZfHaBuJDYrCAf8eyaOrr5TzRR7uctwmL6DctvpvxPdqT2S
	BBi+87T7eymjJNAjVfUl1GqkXjQwwnSw32pTVctP4RLip9oIYj/4+EOktZmVXdwjHVfrSn/SAGV
	s=
X-Gm-Gg: AZFdTZcYzKYakdjaeJionaCk7yGjxK3Zjje6Z6PusuKon5XKssBlrmRJMJBpDM0KntI
	EBn83cag6TLG2a6P/ScCivO5qvqMpziH7QB2xbgXhmSjctJSjcFgKbzhiyWmzHc+k7v6jj62Cds
	rD+f/SSA4C/5soxfyOR197nWUdDizbi7ksTeCEvc2gwgV6pt0c1B8X3HKneEMacBJhgoKy7BAoM
	sOl0DkGJbPzVAQQyO2ph//ytbYpfqkYehTBnIX9thbYSSMM3B55vI3Zh4uGgQv+NxSgfA4mJxB1
	FjVIFu8ds/GGP2xzkKqEa2BrNTJ0u8yyCN1EGGjn8G/5ahHWaGkirCgPWw9kK2EIA46RQVuRKPH
	WKYeXikWByNhlZoIRP9du+Sk9i98oqHm7lMS/DqQ753TyeDPUEgx6nQ5TlCOAn5y5l4T18zqXE3
	euAtiKuA==
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr103517841cf.0.1797586622936;
        Fri, 18 Dec 2026 01:37:02 -0800 (PST)
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr103517411cf.0.1797586622320;
        Fri, 18 Dec 2026 01:37:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c971a5955fsm2724180a12.27.2026.12.18.01.36.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:37:00 -0800 (PST)
Message-ID: <92a79124-8478-46dd-b023-1fc8e0daf7f1@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:36:58 +0100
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
X-Proofpoint-GUID: GbM2urE8kPPA3OzAdJjg8WdrhNednm5h
X-Proofpoint-ORIG-GUID: GbM2urE8kPPA3OzAdJjg8WdrhNednm5h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfXwUtYetqGT04q
 l2BS/pVUV8mKGsK/h9vYJwt2pEfEJec6OS6CdT4ZCsMzvFeOBpO7O18v9d3t983ytVqr8TYQBhx
 GpJuZEEWZSqApdrMYH+DmklfmsDurs1RrbysG0gcOPlDKbMhje+9vPi4w/mTOoPxxhprkoWOThY
 U589nR8Yu4Z0fR5ugTHlyd5cm1r719WXRP2MSUSoYLi6s1aFS53dCjMhhGqd3ZeipZhHWh/pZYk
 AEr/4ABiQrLkO4CxX08tG7UmUVMGcD33qWxsZ5VJa5Mk33bZaU+dP/coJ2sf8soNJ5+J9l+L++M
 n7FU2CFI80y+6Dmeu9SbVTq5zI1YuJEQINsM7H/ubGRGuks3Pn0Gvvv4KIwhumnXLtsB9AyWbaG
 xdAaT/4BvhQYbEL0dDjcA3PGKN522NcMVP6KrlfflveXfIrg1CgxUlJzokwXMECADxQOv1vTkuZ
 672rDyNbZBCcrspVSCA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfX3y4RdDdlpS8e
 f+3hoP2LVg7hf75YsotcYtuHNIC3psJ0DiiF5CDIFOLMv27hV+4ifQG52e754qXe68EM8w9itkT
 5sRzCOLWiwEEkBYlHgLiABbX800DHp8=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24febf cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=jL7wghh38WZc512bbKEA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_013705_743503_92EAA115 
X-CRM114-Status: UNSURE (   7.00  )
X-CRM114-Notice: Please train this message.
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

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

