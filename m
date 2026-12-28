Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A4B606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 09:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fuMIzR56;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=W/783JUP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/wHWM0Shx1yCuYmzDVbGp9yEEk+OcEAEcQYGov2QUAU=; b=fuMIzR56j/Awr+KqOJUkM8bRe0
	D3sULcI5jl0NJh/1N4uh/Z10U6+Ach9WL/7lkDwzlqm5XaeSzYmhZMH81rQjug+169lYmVM6uoApc
	fJ8aPv9/Hj9MXUhC/xMVEtLfWSVswUzajGEVgJ2EKB9LAULWZIz1xM1mBjIIc2aODsBGyBXGrVnMw
	rc8FVagBzuNYTx2hY/tT69rfaACQmGevdDaxUrMoy8Dr/GYhTwk8OXDakg+6ZJV9RJ4VehB2J4dyg
	o7IzQ46FA9N67IOdfijFsOUz81+aQh79wh2aAsI+hVUFz91nj3dqDyWvJYKeJj2ZlGZCWT/QBLnEQ
	OQD9/x1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6xw-00000001qwI-1Khc;
	Mon, 28 Dec 2026 09:24:28 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6xs-00000001qvW-45Mt;
	Mon, 28 Dec 2026 09:24:27 +0000
Received: from abreu.localdomain (dynamic-078-054-023-170.78.54.pool.telefonica.de [78.54.23.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 155324C4DE3C4F;
	Mon, 28 Dec 2026 10:23:40 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Eddie Huang <eddie.huang@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Lee Jones <lee@kernel.org>,
	Macpaul Lin <macpaul.lin@mediatek.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH] rtc: mt6397: Count the years from 1968 again
Date: Mon, 28 Dec 2026 10:23:24 +0100
Message-ID: <20261228092327.410425-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798449821; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=/wHWM0Shx1yCuYmzDVbGp9yEEk+OcEAEcQYGov2QUAU=; 
	b=W/783JUPQS9+nPk6D8CfQkpXtabiSC1eA9Y5qOpLJyUm3j4+93DNeBnA0FBhpuitvQ2DpiTRxxtr
	/atbekvWvjrSYdDSIRD6YKu0smWHttgGfboU09Flm5wXRXL7Lv0fzEMnrU6JDtvfU+eNYmJsxml6Se
	E3l8wZqW+v2MRYdJd/0I8fHkqaQ/4lTnqiUhbHX6pLMC1x4bw0lTMeFptLUiCoJckk0TPvhkgPbcsy
	GJbTMLozLYab47qoydyWtOIWCWSB5o2ucnwiTD5UHSb6rhFGJh1DtoB2VTA/oOuBtAVIorgRcGu28h
	wvUUCL37+ERdVqKXyioq9MK3TmGuFVWg==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_012425_488918_B8E286FC 
X-CRM114-Status: GOOD (  16.22  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since Linux 6.13, the date is wrong on the Acer Chromebook R13 (MT8173 with
MT6397) after switching between kernels. Linux 7.4 reads the date set by
Linux 6.12 as 2086:

    mt6397-rtc mt6397-rtc: setting system clock to 2086-12-27T08:17:30 UTC (3691815450)

After Linux 7.4 has set the clock, Linux 6.12 reads the year 2094.

The year register has seven bits. Before the commit below, the driver stored
the year minus 1968, so 2026 is 58. Now it stores the year minus 1900, so
2026 is 126. The commit wants to keep the reading, and sets start_secs to
1968-01-02 for that, but this only selects the window of 128 years. The
content of the register still differs: 58 is read as 1958, and moved by 128
years to 2086. The day is missing, as 1900 is not a leap year.

The firmware (coreboot, src/soc/mediatek/common/rtc.c) counts from 1968, too.

Counting from 1900 also breaks after February 2028. The register value is 0
then, so Linux treats the year as 1900, which has no February 29th. With 1968
as the base, the leap years match until the end of the range in 2095.

So, subtract 1968 again, and set the range to what the register can hold. The
offset by the RTC core is then not needed, and the devicetree property
start-year still works.

The date is wrong once after updating from a kernel with the commit below,
until the clock is set again.

Fixes: 34bbdc12d04e ("rtc: mt6359: Add RTC hardware range and add support for start-year")
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Written with the help of Claude Code (claude-opus-5-6); cause calculated from boot logs of the device.

 drivers/rtc/rtc-mt6397.c       | 15 +++++++--------
 include/linux/mfd/mt6397/rtc.h |  4 ++++
 2 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/rtc/rtc-mt6397.c b/drivers/rtc/rtc-mt6397.c
index ab402f9f85c3c..c6d39ea0dd72c 100644
--- a/drivers/rtc/rtc-mt6397.c
+++ b/drivers/rtc/rtc-mt6397.c
@@ -78,7 +78,7 @@ static int __mtk_rtc_read_time(struct mt6397_rtc *rtc,
 	tm->tm_mday = data[RTC_OFFSET_DOM];
 	tm->tm_wday = data[RTC_OFFSET_DOW];
 	tm->tm_mon = data[RTC_OFFSET_MTH] & RTC_TC_MTH_MASK;
-	tm->tm_year = data[RTC_OFFSET_YEAR];
+	tm->tm_year = data[RTC_OFFSET_YEAR] + RTC_MIN_YEAR_OFFSET;
 
 	ret = regmap_read(rtc->regmap, rtc->addr_base + RTC_TC_SEC, sec);
 exit:
@@ -120,7 +120,7 @@ static int mtk_rtc_set_time(struct device *dev, struct rtc_time *tm)
 	data[RTC_OFFSET_DOM] = tm->tm_mday;
 	data[RTC_OFFSET_DOW] = tm->tm_wday;
 	data[RTC_OFFSET_MTH] = tm->tm_mon;
-	data[RTC_OFFSET_YEAR] = tm->tm_year;
+	data[RTC_OFFSET_YEAR] = tm->tm_year - RTC_MIN_YEAR_OFFSET;
 
 	mutex_lock(&rtc->lock);
 	ret = regmap_bulk_write(rtc->regmap, rtc->addr_base + RTC_TC_SEC,
@@ -166,7 +166,7 @@ static int mtk_rtc_read_alarm(struct device *dev, struct rtc_wkalrm *alm)
 	tm->tm_hour = data[RTC_OFFSET_HOUR] & RTC_AL_HOU_MASK;
 	tm->tm_mday = data[RTC_OFFSET_DOM] & RTC_AL_DOM_MASK;
 	tm->tm_mon = data[RTC_OFFSET_MTH] & RTC_AL_MTH_MASK;
-	tm->tm_year = data[RTC_OFFSET_YEAR] & RTC_AL_YEA_MASK;
+	tm->tm_year = (data[RTC_OFFSET_YEAR] & RTC_AL_YEA_MASK) + RTC_MIN_YEAR_OFFSET;
 
 	tm->tm_mon--;
 
@@ -202,7 +202,7 @@ static int mtk_rtc_set_alarm(struct device *dev, struct rtc_wkalrm *alm)
 	data[RTC_OFFSET_MTH] = ((data[RTC_OFFSET_MTH] & ~(RTC_AL_MTH_MASK)) |
 				(tm->tm_mon & RTC_AL_MTH_MASK));
 	data[RTC_OFFSET_YEAR] = ((data[RTC_OFFSET_YEAR] & ~(RTC_AL_YEA_MASK)) |
-				(tm->tm_year & RTC_AL_YEA_MASK));
+				((tm->tm_year - RTC_MIN_YEAR_OFFSET) & RTC_AL_YEA_MASK));
 
 	if (alm->enabled) {
 		ret = regmap_bulk_write(rtc->regmap,
@@ -371,10 +371,9 @@ static int mtk_rtc_probe(struct platform_device *pdev)
 	device_init_wakeup(&pdev->dev, true);
 
 	rtc->rtc_dev->ops = &mtk_rtc_ops;
-	rtc->rtc_dev->range_min = RTC_TIMESTAMP_BEGIN_1900;
-	rtc->rtc_dev->range_max = mktime64(2027, 12, 31, 23, 59, 59);
-	rtc->rtc_dev->start_secs = mktime64(1968, 1, 2, 0, 0, 0);
-	rtc->rtc_dev->set_start_time = true;
+	/* The year register has 7 bits, and firmware and Linux count from 1968. */
+	rtc->rtc_dev->range_min = mktime64(RTC_MIN_YEAR, 1, 1, 0, 0, 0);
+	rtc->rtc_dev->range_max = mktime64(RTC_MIN_YEAR + 127, 12, 31, 23, 59, 59);
 
 	ret = devm_rtc_register_device(rtc->rtc_dev);
 	if (ret)
diff --git a/include/linux/mfd/mt6397/rtc.h b/include/linux/mfd/mt6397/rtc.h
index f4da579ec6385..f9a7224d5dcff 100644
--- a/include/linux/mfd/mt6397/rtc.h
+++ b/include/linux/mfd/mt6397/rtc.h
@@ -67,6 +67,10 @@
 #define RTC_PDN2               0x002e
 #define RTC_PDN2_PWRON_ALARM   BIT(4)
 
+#define RTC_MIN_YEAR           1968
+#define RTC_BASE_YEAR          1900
+#define RTC_MIN_YEAR_OFFSET    (RTC_MIN_YEAR - RTC_BASE_YEAR)
+
 #define MTK_RTC_POLL_DELAY_US  10
 #define MTK_RTC_POLL_TIMEOUT   (jiffies_to_usecs(HZ))
 
-- 
2.56.1


