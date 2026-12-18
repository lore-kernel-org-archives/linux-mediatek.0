Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D64606A332
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 15:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eMb5uzlD;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OUpmrxqW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e7MUOQLf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=m0pkedDtRgRGS9s0gZYhOliBqrBYdKKBPw6BQm5vFFU=; b=eMb5uzlDyzD33b
	RqPn6lDEMlJQupBF7NCouPQHBXuRL4kVq983gXoIcelV1Dv/lnrUlPrK818QUz17gLmfvrDGXTKih
	tcDHSvdr8M5T43Sb18bjOtvinXg+FV0Or4bco5XfPKAv6yVXGa9a8y34K7bYXF2wbWA1fbPxNvGcL
	mRc07wEDSkxVzoknJsXssAQ7brelAVxGenTSONiVRyNT9Hy8erT/eEjV41pPH+Y4ZhwMJ2C8ymjrZ
	+hN5vb+M04C08d+oetp6V38s4GN7dIng58A4YFQVBxoFnDGRNWUft8vKrDecxhJ1HrZIaFqHstenF
	Ak7J8SDB/AFRAru8g9qA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZSt-00000002qvD-23Xr;
	Fri, 18 Dec 2026 15:01:47 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZSq-00000002quF-3t85
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 15:01:46 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEbkb44192707
	for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 15:01:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m0pkedDtRgRGS9s0gZYhOliBqrBYdKKBPw6BQm5vFFU=; b=OUpmrxqWNTxhuW6r
	K2W8twy67zoE0A/M++gy6SnY11RdyOrF34RGGDfAuOhaKLQBi65bCrx9NayMrXq+
	t/DuW6UQ36MINRxnyyBcgw+6exgzwkp/fVlK5FVAM4+GyJieVWN714WwxNS2moj4
	TaGo5o/wn9pTa6Hx4dnG30/I1OUr99dB2/unoM4BRRom0Hur0ng8kCeAVLUENb9i
	z2tUOy/Ja18KnEp2g5si1LSujrGplIuIFpGS0yhaqX1vAz6PLDGiPoHy+HlRjTaK
	1ZfmdP8HfXoT/10XCLD4zulxK6pfsZzdN/H+25EJoToNZT6HP/rwoZhHoKCh0luL
	AQtU9A==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5angf6m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 15:01:42 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1210f6638so134911e0c.0
        for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 07:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797606101; x=1798210901; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m0pkedDtRgRGS9s0gZYhOliBqrBYdKKBPw6BQm5vFFU=;
        b=e7MUOQLf3/ndKkpF9Dh5JPLmnB5oo2KsXI2Dw4smL5Y+Q9YOqK6CtMaR8h1bhbRn3G
         gE1Y78EzBYBhzWJZTljfxPYgnINiGAgB4HSf6VevvpxKFe/solSghrZl2Nuz+CEqQw2w
         byJPGwrG6JLAOdZBEfDpr7kWkwzEXvAvxuub3TYQHeoNf0zq1jEHTiwki7i73Oq8ocTh
         R0C7OGxTGSGtNP6qCEEhVnducovTOACInYVpD3ilVnxBY0EOwm83Svu76J+9zpi+L3iD
         7PupzB/ISe5XKb8e6xu3v1SqPkhagtqNKN9OccNq+9gAG0ak3jv6gg4o5YTT6TnwYeT+
         CCyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606101; x=1798210901;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m0pkedDtRgRGS9s0gZYhOliBqrBYdKKBPw6BQm5vFFU=;
        b=eWOBSscgmKcSpAfYMr4f2bfnYhAIK3JPtalSZqVUyWtGlAvewT5cextgcUGgHdhmIN
         O1uN6k4rmgESM0fXiB4vIKW3DSODQvg9+RmXEJkX3YNl+R6dlb67ohtXBFVVB6qknsE2
         P1pddRtnCamRv0GmB8WGv/pabfXn1av22XEctbVojuGx+492d+SzYLhhWndwmZ4vuBLL
         U5K+tEatKpj72kNoU181f0U6A1v3WYw5RJfj4ql3u/xtZ4UGnyw50e/ieZ6PXuVWAUOY
         1sWMpJ5EgGSGl1fGYqZqnOSGAxpAzCc8DZcPGVCTjQXmZBJ8Z5RQgTY/tMFS9WWep/8M
         RfOw==
X-Forwarded-Encrypted: i=1; AL+hErFx4HgxuEoCWV9MgiXdyoEIMEfMqc3H1+7sj+ocANt55mFEz6ACsfG2JWkJbZTAnP81gOxoyZ9mROQ/zM2vSw==@lists.infradead.org
X-Gm-Message-State: AB4q+uF4ApjJ9JCqEoLZwJfRq8j+ZzgplQd//XNeGIe/96JfxIBdBLQC
	jECNurcNFY1tvQepDcVWk2gwueTTYq3nVJL0gUi07GuIjqNfLdpzf/O/YyFiHbYYd3MdMlLcceg
	fNo0MY4BFT83S2z6k385ARWIDTRM/pyX5reecYqQxIAsR7vQ0Ae1IfgwwVbUCxngp+I2sPNUBRH
	k=
X-Gm-Gg: AZFdTZe/ldA6SvJTVIUnjD0ye5/fkp2tVcqBSAV8qAy72B8a5DfU+OdKZsb8j0jF0wl
	DmV+Z2rdSCC4F/phffheGCO1Bkk7yC8CZQNuQD3BIgvx48KQIqoWiafoaATNq0N8a1f+QjBzU23
	On3MCWbwMaxGFGx5IazXk04CCQzvWu3xDFAMTZzniV70c1p0Cbe5XMsyLL2T9iwePLThRjVrTQG
	XnV8Clc/wJ/ADTGdYb+/c2lEVr02uSgrDzRf4mIQICAGGG5g3ngOhG0Mk9+DD9VU6DkEdj1DENg
	RL1f3pBZKorTQKareLgaF726GS7Rr3PtzMLlRVraRDXSmkgE6fmmsIncIjMMU4bwRyBnjdk6bPJ
	TryQES5thOf1I4l83w8iKTRAxLfjsDTGlKVmB3IGJ2BbY0SDjUsRoKcKKbvKVSlGL7lNas+dCHv
	o2/T1j8A==
X-Received: by 2002:a67:f610:0:b0:7dd:7d86:d9 with SMTP id ada2fe7eead31-7dd7d860253mr988255137.1.1797606101285;
        Fri, 18 Dec 2026 07:01:41 -0800 (PST)
X-Received: by 2002:a67:f610:0:b0:7dd:7d86:d9 with SMTP id ada2fe7eead31-7dd7d860253mr988101137.1.1797606100494;
        Fri, 18 Dec 2026 07:01:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c243sm2507904e87.49.2026.12.18.07.01.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:01:39 -0800 (PST)
Message-ID: <084d6fb1-a671-4e59-abf6-7e1cde2c195b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:01:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFT 11/19] clk: imx: Pass struct device * in clock
 registration
To: Peng Fan <peng.fan@oss.nxp.com>, Konrad Dybcio <konradybcio@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andrew Jeffery <andrew@codeconstruct.com.au>,
        Billy Tsai <billy_tsai@aspeedtech.com>,
        Tan Siewert <tan.siewert@9elements.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Taichi Sugaya <sugaya.taichi@socionext.com>,
        Takao Orito <orito.takao@socionext.com>,
        =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>,
        Andrew Lunn <andrew@lunn.ch>,
        Gregory Clement <gregory.clement@bootlin.com>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
        Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
        Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Santosh Shilimkar <ssantosh@kernel.org>,
        Martin Tuma <martin.tuma@digiteqautomotive.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Lee Jones <lee@kernel.org>, Jiawen Wu <jiawenwu@trustnetic.com>,
        Mengyuan Lou <mengyuanlou@net-swift.com>,
        Andrew Lunn
 <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Linus Walleij <linusw@kernel.org>,
        Thierry Reding <thierry.reding@kernel.org>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Magnus Damm <magnus.damm@gmail.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>,
        linux-acpi@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
        imx@lists.linux.dev, linux-media@vger.kernel.org, mfd@lists.linux.dev,
        netdev@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-tegra@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
        linux-samsung-soc@vger.kernel.org
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-11-c6e928b44ea4@oss.qualcomm.com>
 <axdRgpptABbVUdj9@shlinux89>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <axdRgpptABbVUdj9@shlinux89>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b254ad6 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=6Ci8Ao-O2_WJugAtvMEA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1OSBTYWx0ZWRfXy3ML2+mQLc2Q
 /d70zu9ypVWwe8M3i6oDIO2m5r1csyDvxVf+kU+O4OMD/gv6HoBCJMl5UmngRFbcfioGpirv8SM
 90rWiJdZkGyynqHQVQ2YHiOJe0/Of9EdZlqWA9xoq5nWDAtg5wX10tc9OOZx7un2KoDvS05x6dh
 mXj07hzTmQRmqh1NVbcNJzVaOCwvKnbHCw8gSCnM2jh6n6wdQxdUpx4LR7r/jnl1VuJ2gPuL830
 Kkzkp101mu60AaRBnUELK4Ee7UrcuzafJp4/T3t3Rydu+l3oxr0CtseM/6m0khPqNg/nIsFc3MZ
 xcIWNn8of5WqGu/46wU5RrErnIYuMtAS530kH2HG3KZBmI/A/FNZZ1i1FY5meMv/HQBu+xUp1S+
 S0pOQAywaawv+Acy1xqGNs3imrn0j20OFVYpC6c1Lt29xrH3tgGg0CFdGpovoCtxwPuQs0jodpu
 536tf3Bf/yswCHVYxAg==
X-Proofpoint-ORIG-GUID: uCd1O1COiBpElcYqb-bKxievWWFCniF-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1OSBTYWx0ZWRfX1b4K6YjqWCr2
 n3st+9r5now4DvuuebRBteo2w0fsdx1NpQKRFHEDOVc27Gwwpyo2BnTiHAX+34fCeT8xLqQUUU0
 Dtgl5Bpm9RYzzfJx0DbHRZTLRFKkLbw=
X-Proofpoint-GUID: uCd1O1COiBpElcYqb-bKxievWWFCniF-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_070145_087980_07E5EFA3 
X-CRM114-Status: GOOD (  17.25  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 1:38 AM, Peng Fan wrote:
> On Mon, Dec 07, 2026 at 05:40:48PM +0100, Konrad Dybcio wrote:
>> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>
>> Clock registration functions allow the clocks to be associated with
>> their provider, e.g. to track their runtime PM state. Pass the nearby
> 
> For the SoCs listed below, there is no runtime for clock generator, they
> are always on when SoC is powered up.
> 
> Not sure whether there are other benifits.

One thing I failed to emphasize or even mention was that there's
added (and perhaps unnecessary) complexity in the clock core stemming
from device-less clocks.

My intent was to get rid of the cases that we easily can to shrink the
number of them, and to squash the remaining ones which require more
insight later on.

>> struct device ptr to enable that.
>>
>> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> ---
>> drivers/clk/imx/clk-composite-93.c | 10 +++++-----
>> drivers/clk/imx/clk-frac-pll.c     |  7 +++----
>> drivers/clk/imx/clk-fracn-gppll.c  | 18 +++++++++---------
>> drivers/clk/imx/clk-imx8mm.c       | 24 ++++++++++++++++--------
>> drivers/clk/imx/clk-imx8mn.c       | 24 ++++++++++++++++--------
>> drivers/clk/imx/clk-imx8mp.c       | 30 ++++++++++++++++++++----------
>> drivers/clk/imx/clk-imx8mq.c       | 28 +++++++++++++++++++---------
> 
> For i.MX8M, seems composite clks are not handled in your changes.

Right, I asked an LLM to start with the trivial cases first.

Konrad

